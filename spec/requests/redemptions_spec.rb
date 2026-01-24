require "rails_helper"

RSpec.describe "Redemptions API", type: :request do
  let!(:user) { User.create!(points_balance: 100) }

  let!(:reward) do
    Reward.create!(
      name: "Movie Ticket",
      cost_points: 40,
      quantity_available: 1,
      active: true
    )
  end

  describe "POST /redemptions" do
    context "with valid params" do
      it "creates a redemption and returns 201" do
        post "/redemptions", params: {
          redemption: {
            user_id: user.id,
            reward_id: reward.id
          }
        }

        expect(response).to have_http_status(:created)
        expect(JSON.parse(response.body)["points_spent"]).to eq(40)
      end
    end

    context "with insufficient points" do
      it "returns 422" do
        user.update!(points_balance: 10)

        post "/redemptions", params: {
          redemption: {
            user_id: user.id,
            reward_id: reward.id
          }
        }

        expect(response).to have_http_status(:unprocessable_entity)
        expect(JSON.parse(response.body)["error"]).to eq("insufficient_points")
      end
    end
  end
end
