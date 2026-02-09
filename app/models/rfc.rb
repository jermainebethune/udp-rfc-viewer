class Rfc < ApplicationRecord
  belongs_to :protocol, counter_cache: :rfc_count

  validates :number, presence: true, uniqueness: true, numericality: { only_integer: true, greater_than: 0 }
  validates :title, presence: true
  validates :year, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 1969 }
  validates :status, presence: true

  scope :chronological, -> { order(:year, :number) }
  scope :by_number, -> { order(:number) }

  def ietf_url
    "https://www.rfc-editor.org/rfc/rfc#{number}"
  end

  def datatracker_url
    "https://datatracker.ietf.org/doc/rfc#{number}/"
  end

  def display_name
    "RFC #{number}"
  end
end
