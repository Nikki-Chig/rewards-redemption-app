# frozen_string_literal: true

module CLI
  class Menu
    def self.start
      new.start
    end

    def start
      loop do
        puts "\n=== Thanx Rewards CLI ==="
        puts "1. View points balance"
        puts "2. Browse available rewards"
        puts "3. Redeem a reward"
        puts "4. View redemption history"
        puts "5. Exit"
        print "\nChoose an option: "

        case gets.strip
        when "1" then view_balance
        when "2" then list_rewards
        when "3" then redeem_reward
        when "4" then redemption_history
        when "5" then break
        else
          puts "Invalid option"
        end
      end
    end

    private

    def user
      @user ||= User.first
    end

    def view_balance
      puts "\nCurrent points balance: #{user.points_balance}"
    end

    def list_rewards
      rewards = Reward.available

      puts "\nAvailable Rewards:"
      rewards.each do |reward|
        puts "#{reward.id}. #{reward.name} - #{reward.cost_points} points (Qty: #{reward.quantity_available})"
      end
    end

    def redeem_reward
      print "\nEnter reward ID to redeem: "
      reward_id = gets.strip.to_i

      result = RewardRedemptionService.call(
        user_id: user.id,
        reward_id:
      )

      if result.success?
        puts "Reward redeemed successfully!"
      else
        puts "Redemption failed: #{humanize_error(result.error)}"
      end
    end

    def redemption_history
      puts "\nRedemption History:"
      user.redemptions.order(created_at: :desc).each do |r|
        puts "- #{r.reward.name} (#{r.points_spent} points) at #{r.created_at}"
      end
    end

    def humanize_error(error)
      case error
      when :insufficient_points then "Insufficient points"
      when :out_of_stock then "Reward out of stock"
      when :inactive_reward then "Reward inactive"
      else "Unknown error"
      end
    end
  end
end
