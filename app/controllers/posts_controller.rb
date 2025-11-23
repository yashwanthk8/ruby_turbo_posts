class PostsController < ApplicationController
  def index
    @posts = Post.order(id: :desc)
  end

  def create
    @post = Post.new(post_params)

    if @post.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to posts_path }
      end
    else
      render :index
    end
  end

  private

  def post_params
    params.require(:post).permit(:title, :body)
  end
end
