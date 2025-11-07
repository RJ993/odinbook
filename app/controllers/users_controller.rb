class UsersController < ApplicationController
  def index
    @blacklist = generate_blacklist
    @users = User.where.not(id: @blacklist)
  end

  def show
  end

  private

  def generate_blacklist
    blacklist = [ current_user.id ]
    followed = Follow.joins(:follower).where("follower_id = ?", current_user)
    followed.each do |follow|
        blacklist.push(follow.followed.id)
    end
    follower = Follow.joins(:followed).where("followed_id = ?", current_user)
    follower.each do |follow|
        blacklist.push(follow.follower.id)
    end
    blacklist
  end
end
