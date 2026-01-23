module CLI
  class RewardsCLI
    def self.redeem(user_id:, reward_id:)
      result = RewardRedemptionService.call(
        user_id:,
        reward_id:
      )

      if result.success?
        puts "Reward redeemed successfully!"
      else
        puts "Redemption failed: #{result.error}"
      end
    end
  end
end
