class ProtocolsController < ApplicationController
  def index
    @protocols = Protocol.includes(:rfcs).all
  end

  def show
    @protocol = Protocol.find_by!(slug: params[:slug])
    @rfcs = @protocol.rfcs.chronological
  end
end
