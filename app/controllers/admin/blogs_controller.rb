module Admin
  class BlogsController < BaseController
    before_action :authenticate_admin_user!
    before_action :set_blog, only: [:edit, :update, :destroy]

    def index
      @blogs = Blog.order(created_at: :desc)
    end

    def new
      @blog = Blog.new
    end

 def create
  @blog = current_admin_user.blogs.new(blog_params)

  case
  when params[:draft]
    @blog.published = false
    @blog.published_at = nil
  when params[:publish]
    @blog.published = true
    @blog.published_at ||= Time.current
  when params[:schedule]
    @blog.published = true
    # published_at is already set from the form
  end

  if @blog.save
    redirect_to admin_blogs_path, notice: "Blog was successfully saved."
  else
    render :new, status: :unprocessable_entity
  end
end

def update
  case
  when params[:draft]
    @blog.published = false
    @blog.published_at = nil
  when params[:publish]
    @blog.published = true
    @blog.published_at ||= Time.current
  when params[:schedule]
    @blog.published = true
    # published_at stays as set in the form
  end

  if @blog.update(blog_params)
    redirect_to admin_blogs_path, notice: "Blog was successfully updated."
  else
    render :edit, status: :unprocessable_entity
  end
end



    def show
     @blog = Blog.find_by(slug: params[:id])
     redirect_to admin_blogs_path, notice: "Viewing blog in admin is not supported" 
    end

    # def update
    #   if @blog.update(blog_params)
    #     redirect_to admin_blogs_path, notice: "Blog updated successfully"
    #   else
    #     render :edit
    #   end
    # end
    def destroy
     @blog = Blog.find_by(slug: params[:id])
      if @blog
       @blog.destroy
       redirect_to admin_blogs_path, notice: "Blog deleted"
      else
       redirect_to admin_blogs_path, alert: "Blog not found"
      end
    end

    private

    def set_blog
    @blog = Blog.find_by(slug: params[:id])
    unless @blog
    redirect_to admin_blogs_path, alert: "Blog not found"
    end
    end

    def blog_params
      params.require(:blog).permit(:title, :content, :published, :published_at)
    end
  end
end
