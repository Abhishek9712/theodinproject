class BlogsController < ApplicationController
  def index
    @blogs = Blog.where(published: true).where("published_at <= ?", Time.current).order(published_at: :desc)
  end

  def show
    @blog = Blog.find_by(slug: params[:id])
  end
end
