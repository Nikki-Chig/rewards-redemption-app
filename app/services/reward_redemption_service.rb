class RewardRedemptionService
  Result = Struct.new(:success?, :redemption, :error, keyword_init: true)

  class InsufficientPointsError < StandardError; end
  class OutOfStockError < StandardError; end
  class InactiveRewardError < StandardError; end

  def self.call(user_id:, reward_id:)
    new(user_id:, reward_id:).call
  end

  def initialize(user_id:, reward_id:)
    @user_id = user_id
    @reward_id = reward_id
  end

  def call
    redemption = nil

    ActiveRecord::Base.transaction do
      user = User.lock.find(@user_id)
      reward = Reward.lock.find(@reward_id)

      raise InactiveRewardError unless reward.active?
      raise OutOfStockError unless reward.quantity_available.positive?
      raise InsufficientPointsError if user.points_balance < reward.cost_points

      user.update!(
        points_balance: user.points_balance - reward.cost_points
      )

      reward.update!(
        quantity_available: reward.quantity_available - 1
      )

      redemption = Redemption.create!(
        user:,
        reward:,
        points_spent: reward.cost_points
      )
    end

    Result.new(success?: true, redemption:)
  rescue InsufficientPointsError
    Result.new(success?: false, error: :insufficient_points)
  rescue OutOfStockError
    Result.new(success?: false, error: :out_of_stock)
  rescue InactiveRewardError
    Result.new(success?: false, error: :inactive_reward)
  end
end
