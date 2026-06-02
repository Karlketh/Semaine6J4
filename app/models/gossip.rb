class Gossip < ApplicationRecord

  belongs_to :user
  has_many :comments
  has_many :likes

  def liked_by?(user)
    return false unless user
    likes.exists?(user: user)
  end

  validates :title,
    presence: true,
    length: { minimum: 3, maximum: 14 }

  validates :content,
    presence: true

end