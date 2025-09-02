namespace :monkcoins do
  desc "Backfill monkcoins for users based on approved project submissions and referrals"
  task backfill: :environment do
    coins_per_project = 10000
    coins_per_referral = 300

    puts "Backfilling monkcoins for users..."

    # Step 1: Count approved project submissions per user
    approved_counts = ProjectSubmission
      .where(is_approved: true)
      .group(:user_id)
      .count 

 
    referral_counts = User
      .where.not(referrer_email: nil)
      .group(:referrer_email)
      .count 

    
    referrers = User.where(email: referral_counts.keys).index_by(&:email)

    monkcoins_by_user = Hash.new(0)


    approved_counts.each do |user_id, approved_project_count|
      monkcoins_by_user[user_id] += approved_project_count * coins_per_project
    end

    referral_counts.each do |referrer_email, referral_count|
      referrer_user = referrers[referrer_email]
      next unless referrer_user

      monkcoins_by_user[referrer_user.id] += referral_count * coins_per_referral
    end

    
    
    monkcoins_by_user.each do |user_id, total_monkcoins|
      user = User.find_by(id: user_id)
      next unless user

      user.update(monkcoins: total_monkcoins)

      puts "User #{user.username} (ID: #{user.id}) awarded #{total_monkcoins} monkcoins."
    end

    puts "Monkcoins backfill complete!"
  end
end
