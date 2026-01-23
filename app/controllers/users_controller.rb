class UsersController < ApplicationController
  before_action :set_user

  def show
    render json: {
      id: @user.id,
      points_balance: @user.points_balance
    }
  end

  def redemptions
    render json: @user.redemptions.order(created_at: :desc)
  end

  private

  def set_user
    @user = User.find(params[:id])
  end
end
