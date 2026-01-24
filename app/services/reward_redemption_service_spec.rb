require "rails_helper"

RSpec.describe RewardRedemptionService do
  let!(:user) do
    User.create!(points_balance: 100)
  end

  let!(:reward) do
    Reward.create!(
      name: "Free Coffee",
      cost_points: 50,
      quantity_available: 2,
      active: true
    )
  end

  describe ".call" do
    context "when redemption is valid" do
      it "deducts points, reduces inventory, and creates a redemption" do
        result = described_class.call(
          user_id: user.id,
          reward_id: reward.id
        )

        expect(result.success?).to be true

        user.reload
        reward.reload

        expect(user.points_balance).to eq(50)
        expect(reward.quantity_available).to eq(1)
        expect(Redemption.count).to eq(1)
      end
    end

    context "when user has insufficient points" do
      it "does not create a redemption or update state" do
        user.update!(points_balance: 10)

        result = described_class.call(
          user_id: user.id,
          reward_id: reward.id
        )

        user.reload
        reward.reload

        expect(result.success?).to be false
        expect(result.error).to eq(:insufficient_points)
        expect(user.points_balance).to eq(10)
        expect(reward.quantity_available).to eq(2)
        expect(Redemption.count).to eq(0)
      end
    end

    context "when reward is out of stock" do
      it "does not allow redemption" do
        reward.update!(quantity_available: 0)

        result = described_class.call(
          user_id: user.id,
          reward_id: reward.id
        )

        expect(result.success?).to be false
        expect(result.error).to eq(:out_of_stock)
        expect(Redemption.count).to eq(0)
      end
    end

    context "when reward is inactive" do
      it "does not allow redemption" do
        reward.update!(active: false)

        result = described_class.call(
          user_id: user.id,
          reward_id: reward.id
        )

        expect(result.success?).to be false
        expect(result.error).to eq(:inactive_reward)
      end
    end
  end
end
