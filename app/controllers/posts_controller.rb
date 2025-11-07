class PostsController < ApplicationController
  def index
    @posts = Post.where(author_id: current_user.id).includes(:author)
    @follows = Follow.where(follower: current_user, status: :accepted)
    @requests = Follow.where(followed: current_user, status: :pending)
  end

  def show
    @post = Post.find(params[:id])
    @comments = @post.comments.includes(:author)
  end

  def new
    @post = current_user.posts.build
  end

  def create
    @post = current_user.posts.build(post_params)
    respond_to do |format|
      if @post.save
        format.turbo_stream { render turbo_stream: turbo_stream.append("posts", @post) }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def edit
    @post = Post.find(params[:id])
  end

  def update
    @post = Post.find(params[:id])
      respond_to do |format|
      if @post.update (post_params)
        format.turbo_stream  { render turbo_stream: turbo_stream.update("post_#{@post.id}", @post) }
      else
        format.html  { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @post = Post.find(params[:id])
    @post.destroy

    respond_to do |format|
      format.html { redirect_to root_path, notice: "Post deleted" }
      format.turbo_stream  { render turbo_stream: turbo_stream.remove("post_#{@post.id}") }
    end
  end

  private

  def post_params
    params.expect(post: [ :content ])
  end
end
