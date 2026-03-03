class PostsController < ApplicationController
    before_action :authenticate_user!, except: [:index, :show]
    def index
        @posts = Post.order(created_at: :desc)
    end

    def new
        @post = Post.new
    end

   def create
  # Associate the post with the currently logged-in user
  @post = current_user.posts.build(post_params)

  if @post.save
    redirect_to root_path, notice: "Post created successfully"
  else
    render :new
  end
end

    def show 
    end

    def update
    end

    def destroy
    end

    private
    def post_params
        params.require(:post).permit(:title, :description, :image)
    end

end
