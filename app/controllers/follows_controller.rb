class FollowsController < ApplicationController
  def create
    @user = User.find(params[:id])
    @follow = @user.follows.build(follow_params)

    if @follow.save
      flash[:notice] = "Request has been sent"
    else
      flash.now[:alert] = "Something is not right."
    end
  end

  def update
    @user = User.find(params[:id])
    @follow = Follow.find_by(followed: current_user, follower: @user)

    if @follow.update(follow_params)
      flash[:notice] = "#{@user.username} is now following you"
    else
      flash.now[:alert] = "Something is not right."
    end
  end


  def destroy
   @user = User.find(params[:id])
   @follow = Follow.find_by(followed: current_user, follower: @user)

    if @follow
      @follow.destroy
      flash[:notice] = "#{@user.username} is no longer following you"
    else
      flash.now[:alert] = "Something is not right."
    end
  end

  private

  def follow_params
      params.expect(follow: [ :followed_id, :follower_id, :status ])
  end
end
