require "rails_helper"

RSpec.describe "Gallery", type: :request do
  it "is open to guests" do
    get gallery_path

    expect(response).to have_http_status(:success)
  end
end
