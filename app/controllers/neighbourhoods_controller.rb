class NeighbourhoodsController < ApplicationController
  def index
    @neighbourhoods = Neighbourhood.order(:name)
  end

  def show
    @neighbourhood = Neighbourhood.find(params[:id])
    @trees = @neighbourhood.trees.limit(100)
  end
end
