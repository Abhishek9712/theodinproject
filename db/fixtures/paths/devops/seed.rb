# ************************
# Path - Full Stack Python
# ************************
path = Seeds::PathBuilder.build do |builder|
  builder.title = 'DevOps (Coming Soon)'
  builder.short_title = 'DevOps (Coming Soon)'
  builder.description = 'Learn how to deploy your application to cloud and manage the deployment though code. Learn devops automation tools such as github actions, terraform, ansible and kubernetes to scale the application'
  builder.identifier_uuid = '05aa3901-d1c5-4728-8ccc-0b910fb881ef'
  builder.position = 4
  builder.badge_uri = 'badge-full-stack-python.svg'
end

# ************************
# Course - Python Backend
# ************************
course = path.add_course do |course|
  course.title = 'Devops (Coming Soon)'
  course.description = 'Learn how to deploy your application to cloud and manage the deployment though code. Learn devops automation tools such as github actions, terraform, ansible and kubernetes to scale the application'
  course.identifier_uuid = '2620df3f-d6e1-45b1-ac78-e2c8552014e6'
  course.badge_uri = 'badge-foundations.svg'
end

# ===========================
# SECTION - Coming Soon
# ===========================
course.add_section do |section|
  section.title = 'Coming Soon'
  section.description = 'Coming Soon'
  section.identifier_uuid = 'e507576e-602a-4192-91bd-9e081b2e8278'

  section.add_lessons(
    devops_lessons.fetch('Coming Soon'),
  )
end


course.delete_removed_seeds
path.delete_removed_courses
