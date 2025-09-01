# db/seeds/career_services.rb

puts "Creating Career Services..."

CareerService.create!([
  {
    name: "Offline Resume Review",
    description: "Get detailed feedback on your resume from industry experts",
    cost_in_monkcoins: 500,
    service_type: "resume_review",
    active: true
  },
  {
    name: "30-minute 1:1 Career Counselling with Rahul Gupta",
    description: "Personal career guidance session with experienced mentor",
    cost_in_monkcoins: 1500,
    service_type: "career_counselling",
    active: true
  },
  {
    name: "1-hour Mock Interview",
    description: "Comprehensive mock interview covering DSA, Resume Review, and Behavioural Round with detailed feedback",
    cost_in_monkcoins: 3000,
    service_type: "mock_interview",
    active: true
  },
  {
    name: "Job Referrals at 5 Companies",
    description: "Get referrals at top tech companies",
    cost_in_monkcoins: 5000,
    service_type: "job_referrals",
    active: true,
    coming_soon: true
  }
])

puts "Created #{CareerService.count} career services"