# ************************
# Path - Full Stack Python
# ************************
path = Seeds::PathBuilder.build do |builder|
  builder.title = 'Gen AI (In progress)'
  builder.short_title = 'Gen AI app (In progress)'
  builder.description = 'Learn how to build agentic RAG applications with openai, langchain and langgraph Built on top of solid foundation in FastAPI and Pydantic'
  builder.identifier_uuid = 'd3cfe251-f120-4829-aa63-5b4d7fd6b65a'
  builder.position = 2
  builder.badge_uri = 'badge-full-stack-python.svg'
end

# ************************
# Course - Python Backend
# ************************
course = path.add_course do |course|
  course.title = 'Gen AI app (In Progress)'
  course.description = 'Learn how to build agentic RAG applications with openai, langchain and langgraph Built on top of solid foundation in FastAPI and Pydantic'
  course.identifier_uuid = '3694084a-5e58-452d-b99e-679c1a477925'
  course.badge_uri = 'badge-foundations.svg'
end

# ===========================
# SECTION - Python Basics
# ===========================
course.add_section do |section|
  section.title = 'Python Basics'
  section.description = 'Core Python concepts to get started building real applications.'
  section.identifier_uuid = '9270a22f-91b0-4c52-9041-33bff5441e78'

  section.add_lessons(
    python_backend_lessons.fetch('Inside Python'),
    python_backend_lessons.fetch('Hands Behind Python'),
    python_backend_lessons.fetch('Python Toolbox'),
    python_backend_lessons.fetch('Python Getting Started'),
    python_backend_lessons.fetch('Level Up Python Exercises'),
    python_backend_lessons.fetch('Python mini project'),
    gen_ai_app_lessons.fetch('Chainlit Project'),
  )
end

# ===========================
# SECTION - FastAPI
# ===========================
course.add_section do |section|
  section.title = 'FastAPI'
  section.description = 'Learn how to build modern, high-performance APIs using FastAPI.'
  section.identifier_uuid = 'eab9dff2-fe10-45d0-9002-596ed9713b43' # Replace with real UUID

  section.add_lessons(
    python_backend_lessons.fetch('Fast API kickoff'),
    python_backend_lessons.fetch('Basic API Features'),
    python_backend_lessons.fetch('Database Integration'),
    python_backend_lessons.fetch('Advanced Features'),
    python_backend_lessons.fetch('Testing and Deployment Capstone'),
    python_backend_lessons.fetch('Python capstone project'),
  )
end

course.add_section do |section|
  section.title = 'OpenAI'
  section.description = 'Learn how to build modern, high-performance APIs using FastAPI.'
  section.identifier_uuid = '93de96a5-41c5-4aeb-8b43-11eb84481898'

  section.add_lessons(
    gen_ai_app_lessons.fetch('OpenAI Intro'),
    gen_ai_app_lessons.fetch('Function Calling'),
    gen_ai_app_lessons.fetch('Web Search'),
    gen_ai_app_lessons.fetch('OpenAI Project')
  )
end

course.add_section do |section|
  section.title = 'Integrations'
  section.description = 'Learn how to build modern, high-performance APIs using FastAPI.'
  section.identifier_uuid = '7a64ad97-562c-42de-b7ad-9fc1579eb045'

  section.add_lessons(
    gen_ai_app_lessons.fetch('MCP'),
    gen_ai_app_lessons.fetch('VectorDB')
  )
end

course.add_section do |section|
  section.title = 'Langchain'
  section.description = 'Learn how to build modern, high-performance APIs using FastAPI.'
  section.identifier_uuid = '8066bcfc-e865-4640-aefd-1801291273af'
  
  section.add_lessons(
    gen_ai_app_lessons.fetch('Langchain Intro'),
    gen_ai_app_lessons.fetch('Langchain Setup'),
    gen_ai_app_lessons.fetch('Classifications'),
    gen_ai_app_lessons.fetch('Langchain Project')

  )
end

course.delete_removed_seeds
path.delete_removed_courses
