class RedemptionsController < ApplicationController
  def create
    result = RewardRedemptionService.call(
      user_id: redemption_params[:user_id],
      reward_id: redemption_params[:reward_id]
    )

    if result.success?
      render json: {
        redemption_id: result.redemption.id,
        reward_id: result.redemption.reward_id,
        points_spent: result.redemption.points_spent,
        created_at: result.redemption.created_at
      }, status: :created
    else
      render json: { error: result.error }, status: :unprocessable_entity
    end
  end

  private

  def redemption_params
    params.require(:redemption).permit(:user_id, :reward_id)
  end
end
