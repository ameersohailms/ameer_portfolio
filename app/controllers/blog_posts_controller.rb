class BlogPostsController < ApplicationController
  def index
    @query = params[:q]&.strip
    @category = Category.find_by(slug: params[:category]) if params[:category].present?
    @posts = BlogPost.published.includes(:category, :tags)
    @posts = @posts.where(category: @category) if @category
    @posts = @posts.where("title ILIKE :query OR summary ILIKE :query", query: "%#{@query}%") if @query.present?
    @posts = @posts.order(published_at: :desc).page(params[:page]).per(6)
  end

  def show
    @post = BlogPost.published.find_by!(slug: params[:slug])
  end
end
