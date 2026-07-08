class TreesController < ApplicationController
  def index
    @categories = Category.order(:name)
    @neighbourhoods = Neighbourhood.order(:name)

    @trees = Tree.includes(:category, :neighbourhood)

    if params[:search].present?
      @trees = @trees.where(
        "common_name LIKE ? OR botanical_name LIKE ?",
        "%#{params[:search]}%",
        "%#{params[:search]}%"
      )
    end

    if params[:category_id].present?
      @trees = @trees.where(category_id: params[:category_id])
    end

    if params[:neighbourhood_id].present?
      @trees = @trees.where(neighbourhood_id: params[:neighbourhood_id])
    end

    @trees = @trees.page(params[:page]).per(25)
  end

  def show
    @tree = Tree.find(params[:id])
  end
end
