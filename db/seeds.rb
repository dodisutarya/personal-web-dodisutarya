# This file should ensure the existence of records required to run the application in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "Seeding database..."

# Create Admin User
admin = AdminUser.find_or_create_by!(email: "admin@portfolio.com") do |user|
  user.password = "password"
  user.password_confirmation = "password"
end
puts "  ✓ Admin user created: #{admin.email}"

# Create Profile
profile = Profile.find_or_create_by!(name: "Dodi Sutarya") do |p|
  p.title = "Full Stack Developer"
  p.bio = "Passionate software developer with experience in building modern web applications. I love creating elegant solutions to complex problems."
  p.email = "dodi@example.com"
  p.location = "Indonesia"
  p.github_url = "https://github.com/dodisutarya"
  p.linkedin_url = "https://linkedin.com/in/dodisutarya"
end
puts "  ✓ Profile created: #{profile.name}"

# Create Sample Skills
skills = [
  { name: "Ruby on Rails", category: "Backend", proficiency: 85, position: 1 },
  { name: "Ruby", category: "Backend", proficiency: 80, position: 2 },
  { name: "PostgreSQL", category: "Backend", proficiency: 75, position: 3 },
  { name: "HTML/CSS", category: "Frontend", proficiency: 90, position: 1 },
  { name: "JavaScript", category: "Frontend", proficiency: 75, position: 2 },
  { name: "Hotwire/Turbo", category: "Frontend", proficiency: 70, position: 3 },
  { name: "Git", category: "DevOps", proficiency: 80, position: 1 },
  { name: "Docker", category: "DevOps", proficiency: 65, position: 2 },
  { name: "Linux", category: "DevOps", proficiency: 75, position: 3 },
]

skills.each do |attrs|
  Skill.find_or_create_by!(name: attrs[:name]) do |s|
    s.category = attrs[:category]
    s.proficiency = attrs[:proficiency]
    s.position = attrs[:position]
  end
end
puts "  ✓ #{skills.size} skills created"

# Create Sample Projects
projects = [
  {
    title: "Portfolio Website",
    description: "A personal portfolio website built with Ruby on Rails 8 and MariaDB. Features a modern dark theme, responsive design, and a full admin panel for managing content.",
    technologies: "Ruby on Rails, MariaDB, HTML, CSS, Hotwire",
    featured: true,
    position: 1
  },
  {
    title: "E-Commerce Platform",
    description: "A full-featured e-commerce platform with product catalog, shopping cart, payment integration, and order management system.",
    technologies: "Ruby on Rails, PostgreSQL, Stripe, Redis",
    featured: true,
    position: 2
  },
  {
    title: "Task Management App",
    description: "A collaborative task management application with real-time updates, team features, and project organization tools.",
    technologies: "Ruby on Rails, ActionCable, Turbo, Stimulus",
    featured: true,
    position: 3
  },
]

projects.each do |attrs|
  Project.find_or_create_by!(title: attrs[:title]) do |p|
    p.description = attrs[:description]
    p.technologies = attrs[:technologies]
    p.featured = attrs[:featured]
    p.position = attrs[:position]
  end
end
puts "  ✓ #{projects.size} projects created"

# Create Sample Experience
Experience.find_or_create_by!(company: "Tech Company", role: "Full Stack Developer") do |e|
  e.description = "Building and maintaining web applications using Ruby on Rails. Working with a team of developers to deliver high-quality software solutions."
  e.start_date = Date.new(2024, 1, 1)
  e.current = true
  e.position = 1
end
puts "  ✓ Sample experience created"

# Create Sample Education
Education.find_or_create_by!(institution: "University of Technology") do |e|
  e.degree = "Bachelor of Science"
  e.field = "Computer Science"
  e.start_date = Date.new(2018, 8, 1)
  e.end_date = Date.new(2022, 6, 1)
  e.description = "Studied Computer Science with focus on software engineering and web development."
  e.position = 1
end
puts "  ✓ Sample education created"

puts "\n✅ Seeding completed!"
puts "   Admin login: admin@portfolio.com / password"
