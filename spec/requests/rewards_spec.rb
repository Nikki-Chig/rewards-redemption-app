require "rails_helper"

RSpec.describe "Rewards API", type: :request do
  let!(:reward) do
    Reward.create!(
      name: "Snack",
      cost_points: 20,
      quantity_available: 5,
      active: true
    )
  end

  it "returns available rewards" do
    get "/rewards"

    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body).length).to eq(1)
  end
end
