class LikesController < ApplicationController
  def create
    @post = Post.find(params[:post_id])
    @like = @post.likes.build(like_params)
    if Like.where("supporter_id = ? AND liked_post_id = ?", current_user.id, @post.id).exists? == false
      @like.save
    end
  end

  def destroy
    @post = Post.find(params[:post_id])
    if Like.where("supporter_id = ? AND liked_post_id = ?", current_user.id, @post.id).exists?
      @like = Like.find_by("supporter_id = ? AND liked_post_id = ?", current_user.id, @post.id)
      @like.destroy
    end
  end

  private

  def like_params
    params.expect(like: [ :supporter_id ])
  end
end
