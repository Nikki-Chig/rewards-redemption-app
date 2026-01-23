class RewardsController < ApplicationController
  def index
    rewards = Reward.available
    render json: rewards
  end
end
