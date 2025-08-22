class BlogsController < ApplicationController
  def index
    @blogs = Blog.published
  end

  def show
    @blog = Blog.find_by!(slug: params[:id])
  end
end
