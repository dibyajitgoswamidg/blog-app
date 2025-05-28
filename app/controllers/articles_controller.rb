class ArticlesController < ApplicationController
  before_action :load_article, only: [:edit, :show, :update, :destroy]

  def index
    @articles = Article.all
  end

  def new
    @article = Article.new
  end

  def create
    @article = Article.new(article_params)

    if @article.save
      redirect_to action: :index
    else
      render :new
    end
  end

  def edit; end

  def update
    if @article.update(article_params)
      render :show
    else
      render :edit
    end
  end

  def show; end

  def destroy
    @article.destroy!

    render :index
  end

  private

  def article_params
    params.require(:article).permit(:title, :body)
  end

  def load_article
    @article = Article.find(params[:id])
  end
end
