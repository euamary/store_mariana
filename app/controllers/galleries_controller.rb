class GalleriesController < ApplicationController
  allow_unauthenticated_access

  def show
    @products = Product.with_attached_featured_image.order(:name).select { |product| product.featured_image.attached? }
  end
end
