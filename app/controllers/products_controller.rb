class ProductsController < ApplicationController
  before_action :set_product, only: :show

  def index
    @products = Product.all
    render json: @products
  end

  def show
    render json: @product
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

    def product_params
      params.except(product: [ :name_product, :description_product, :price ])
    end

    def set_product
      @product = Product.find(params[:id])
    end
end
