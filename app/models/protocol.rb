class Protocol < ApplicationRecord
  has_many :rfcs, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  validates :slug, presence: true, uniqueness: true
  validates :description, presence: true

  def to_param
    slug
  end
end
