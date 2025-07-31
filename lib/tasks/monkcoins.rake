namespace :monkcoins do
  desc "Backfill monkcoins for users based on approved project submissions"
  task backfill: :environment do
    coins_per_project = 10

    puts "Backfilling monkcoins for users with approved project submissions..."

    approved_counts = ProjectSubmission
      .where(is_approved: true)
      .group(:user_id)
      .count

    approved_counts.each do |user_id, approved_project_count|
      user = User.find_by(id: user_id)
      next unless user

      coins = approved_project_count * coins_per_project
      user.update(monkcoins: coins)

      puts "User #{user.username} (ID: #{user.id}) awarded #{coins} monkcoins."
    end

    puts "Monkcoins backfill complete!"
  end
end
