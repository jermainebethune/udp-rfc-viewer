class RfcsController < ApplicationController
  def show
    @protocol = Protocol.find_by!(slug: params[:protocol_slug])
    @rfc = @protocol.rfcs.find_by!(number: params[:number])
  end
end
