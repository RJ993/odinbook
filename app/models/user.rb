class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :posts, foreign_key: "author_id", dependent: :destroy
  has_many :comments, foreign_key: "author_id", dependent: :destroy
  has_many :follows, dependent: :destroy
  has_many :followers, through: :follows, source: :follower
  has_many :followed, through: :follows, source: :followed
  has_many :liked_posts, through: :likes, source: :liked_post
  has_many :likes, foreign_key: "supporter_id", dependent: :destroy
end
