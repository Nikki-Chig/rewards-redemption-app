User.create!(points_balance: 100)

Reward.create!(
  name: "Free Coffee",
  cost_points: 50,
  quantity_available: 5,
  active: true
)

Reward.create!(
  name: "Movie Ticket",
  cost_points: 80,
  quantity_available: 2,
  active: true
)
