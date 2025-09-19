# ************************
# Path - Full Stack Python
# ************************
path = Seeds::PathBuilder.build do |builder|
  builder.title = 'DevOps'
  builder.short_title = 'DevOps '
  builder.description = 'Learn how to deploy your application to cloud and manage the deployment though code. Learn devops automation tools such as github actions, terraform, ansible and kubernetes to scale the application'
  builder.identifier_uuid = '05aa3901-d1c5-4728-8ccc-0b910fb881ef'
  builder.position = 4
  builder.badge_uri = 'badge-full-stack-python.svg'
end

# ************************
# Course - Devops
# ************************
course = path.add_course do |course|
  course.title = 'Devops'
  course.description = 'Learn how to deploy your application to cloud and manage the deployment though code. Learn devops automation tools such as github actions, terraform, ansible and kubernetes to scale the application'
  course.identifier_uuid = '2620df3f-d6e1-45b1-ac78-e2c8552014e6'
  course.badge_uri = 'badge-foundations.svg'
end

# ===========================
# SECTION - GitHub Action
# ===========================
course.add_section do |section|
  section.title = 'Github action course'
  section.description = 'Github action course'
  section.identifier_uuid = 'b39004e7-8aef-420b-97d4-bf9d9a15281c'

  section.add_lessons(
    devops_lessons.fetch('What is Devops'),
    devops_lessons.fetch('Basic Knowledge'),
    devops_lessons.fetch('First Workflow'),
    devops_lessons.fetch('Github Action'),
    devops_lessons.fetch('Linting')
  )
end

# ===========================
# SECTION - Terraform
# ===========================
course.add_section do |section|
  section.title = 'Terraform'
  section.description = 'Terraform'
  section.identifier_uuid = 'e0218d1c-6c71-4521-8854-5f79713ea3a5'

  section.add_lessons(
    devops_lessons.fetch('Basic Terraform'),
    devops_lessons.fetch('Terraform infra Creation'),
    devops_lessons.fetch('Terraform Manage infra'),
    devops_lessons.fetch('HCP Terraform'),
    devops_lessons.fetch('Terraform')
  )
end

# ===========================
# SECTION - Ansible
# ===========================
course.add_section do |section|
  section.title = 'Ansible'
  section.description = 'Ansible'
  section.identifier_uuid = '5110e9b6-298e-4ad5-a583-9424bb8ab5f5'

  section.add_lessons(
    devops_lessons.fetch('Basic Ansible'),
    devops_lessons.fetch('Your First Play Playbook'),
    devops_lessons.fetch('Ansible FireWall'),
    devops_lessons.fetch('Ad Hoc Commands and Tags'),
    devops_lessons.fetch('Loops and Conditionals'),
    devops_lessons.fetch('Roles in Ansible'),
    devops_lessons.fetch('Ansible User Managment')
  )
end



course.delete_removed_seeds
path.delete_removed_courses
