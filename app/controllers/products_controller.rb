class ProductsController < ApplicationController
  def index
    @products = Product.all
  end

  def show
    @product = Product.includes(reviews: :user).find(params[:id])
  end
end
