class Post < ApplicationRecord
  belongs_to :author, class_name: "User"
  has_many :comments, foreign_key: "post_id", dependent: :destroy
  has_many :supporters, through: :likes, source: :supporter
  has_many :likes, foreign_key: "liked_post_id", dependent: :destroy
end
