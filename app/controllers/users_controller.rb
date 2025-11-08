class UsersController < ApplicationController
  def index
    @blacklist = generate_blacklist
    @users = User.where.not(id: @blacklist)
  end

  def show
    @user = User.find(params[:id])
    @profile = Profile.find_by(user: @user)
  end

  private

  def generate_blacklist
    blacklist = [ current_user.id ]
    followed = Follow.joins(:follower).where("follower_id = ?", current_user)
    followed.each do |follow|
        blacklist.push(follow.followed.id)
    end
    blacklist
  end
end
