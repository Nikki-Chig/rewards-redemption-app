require "rails_helper"

RSpec.describe "Users API", type: :request do
  let!(:user) { User.create!(points_balance: 120) }

  it "returns the user's points balance" do
    get "/users/#{user.id}"

    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)["points_balance"]).to eq(120)
  end
end
