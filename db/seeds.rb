AdminUser.find_or_create_by!(email: ENV.fetch("ADMIN_EMAIL", "admin@ameersohail.dev")) do |admin|
  admin.password = ENV.fetch("ADMIN_PASSWORD", "SuperSecret123!")
  admin.password_confirmation = ENV.fetch("ADMIN_PASSWORD", "SuperSecret123!")
  admin.role = :admin
end

AdminUser.find_or_create_by!(email: "ameersohailms@gmail.com") do |admin|
  admin.password = ENV.fetch("ADMIN_PASSWORD", "SuperSecret123!")
  admin.password_confirmation = ENV.fetch("ADMIN_PASSWORD", "SuperSecret123!")
  admin.role = :admin
end

SiteSetting.find_or_initialize_by(key: "linkedin_url").tap do |setting|
  setting.value = "https://www.linkedin.com/in/ameersohail-s-a9b2a0403/"
  setting.save!
end
SiteSetting.find_or_initialize_by(key: "github_url").tap do |setting|
  setting.value = "https://github.com/ameersohailms"
  setting.save!
end
SiteSetting.find_or_initialize_by(key: "whatsapp_url").tap do |setting|
  setting.value = "https://wa.me/8970329981"
  setting.save!
end
SiteSetting.find_or_create_by!(key: "google_maps_url") do |setting|
  setting.value = "https://maps.google.com/?q=Karnataka+India"
end
SiteSetting.find_or_create_by!(key: "education") do |setting|
  setting.value = "Bachelor's degree in Computer Science with a strong emphasis on distributed systems, web architecture, and agile delivery."
end
SiteSetting.find_or_create_by!(key: "interests") do |setting|
  setting.value = "AI automation, system architecture, developer experience, open-source engineering, and mentoring engineering teams."
end

companies = [
  { name: "Coupa", location: "Remote", website: "https://www.coupa.com", description: "Built purchase-to-pay and procurement automation at enterprise scale." },
  { name: "HP Instant Ink Project", location: "Bangalore, India", website: "https://www.hp.com", description: "Delivered subscription-based SaaS and service platform features for HP's ink delivery business." }
]
companies.each do |company_attrs|
  Company.find_or_create_by!(name: company_attrs[:name]) do |company|
    company.assign_attributes(company_attrs)
  end
end

experience_data = [
  {
    company: Company.find_by(name: "Coupa"),
    title: "Enterprise Rails Architect",
    position: "Senior Ruby on Rails Developer",
    start_date: Date.new(2022, 1, 1),
    end_date: Date.new(2024, 12, 31),
    location: "Remote",
    responsibilities: "Designed and implemented high-scale procurement workflows, led Rails 7 -> 8 upgrades, and optimized multiple backend services using PostgreSQL and Redis.",
    tech_stack: "Ruby, Rails, PostgreSQL, Redis, Sidekiq, Docker",
    featured: true,
    published: true
  },
  {
    company: Company.find_by(name: "HP Instant Ink Project"),
    title: "Full Stack Development Lead",
    position: "Senior Developer",
    start_date: Date.new(2019, 5, 1),
    end_date: Date.new(2021, 12, 31),
    location: "Bangalore, India",
    responsibilities: "Led implementation of ink subscription service features, performance tuning, and customer-facing dashboards.",
    tech_stack: "Rails, React, PostgreSQL, Docker, AWS",
    featured: true,
    published: true
  }
]
experience_data.each do |attrs|
  Experience.find_or_create_by!(title: attrs[:title], company: attrs[:company]) do |experience|
    experience.assign_attributes(attrs.except(:company))
  end
end

skills = [
  { name: "Ruby", category: "Backend", proficiency: 95, rank: 1 },
  { name: "Ruby on Rails", category: "Backend", proficiency: 95, rank: 2 },
  { name: "PostgreSQL", category: "Backend", proficiency: 90, rank: 3 },
  { name: "Redis", category: "Backend", proficiency: 85, rank: 4 },
  { name: "Sidekiq", category: "Backend", proficiency: 85, rank: 5 },
  { name: "React", category: "Frontend", proficiency: 80, rank: 1 },
  { name: "JavaScript", category: "Frontend", proficiency: 85, rank: 2 },
  { name: "Bootstrap", category: "Frontend", proficiency: 90, rank: 3 },
  { name: "HTML", category: "Frontend", proficiency: 95, rank: 4 },
  { name: "CSS", category: "Frontend", proficiency: 90, rank: 5 },
  { name: "Docker", category: "DevOps", proficiency: 90, rank: 1 },
  { name: "AWS", category: "DevOps", proficiency: 80, rank: 2 },
  { name: "GitHub Actions", category: "DevOps", proficiency: 85, rank: 3 },
  { name: "LangChain", category: "AI & Automation", proficiency: 75, rank: 1 },
  { name: "LLM Integration", category: "AI & Automation", proficiency: 80, rank: 2 },
  { name: "OpenAI APIs", category: "AI & Automation", proficiency: 80, rank: 3 },
  { name: "AI Agents", category: "AI & Automation", proficiency: 75, rank: 4 }
]
skills.each do |attrs|
  Skill.find_or_create_by!(name: attrs[:name], category: attrs[:category]) do |skill|
    skill.assign_attributes(attrs)
  end
end

projects = [
  {
    title: "Mini Twitter",
    subtitle: "A microblogging social network built with Rails and React",
    description: "A modern social networking prototype featuring authentication, real-time updates, media uploads, and production-grade containerization.",
    github_url: "https://github.com/ameersohail/mini-twitter",
    live_demo_url: "https://example.com/mini-twitter",
    tech_stack: "Rails, React, Docker",
    challenges: "Built a performant feed with caching, authentication, and responsive design for mobile-first users.",
    achievements: "Delivered a polished MVP with realtime feed updates and scalable background processing.",
    featured: true,
    published: true
  },
  {
    title: "Pro Raita",
    subtitle: "Farmer and cattle marketplace platform",
    description: "A B2B marketplace for agricultural supply chain efficiency, designed for farmers and distributors.",
    github_url: "https://github.com/ameersohail/pro-raita",
    live_demo_url: "https://example.com/pro-raita",
    tech_stack: "Rails, PostgreSQL, Docker",
    challenges: "Enabled secure marketplace access, multi-tenant workflows, and logistics coordination.",
    achievements: "Supported end-to-end product discovery and order management across farm ecosystems.",
    featured: true,
    published: true
  },
  {
    title: "AI Agent for Rails Admin",
    subtitle: "Natural language API orchestration inside Rails Admin",
    description: "A Rails admin enhancement that interprets natural language prompts and executes APIs to manage application workflows.",
    github_url: "https://github.com/ameersohail/rails-admin-ai-agent",
    live_demo_url: "https://example.com/rails-admin-ai-agent",
    tech_stack: "Rails, Hotwire, OpenAI APIs",
    challenges: "Integrated secure language understanding with admin authorization boundaries.",
    achievements: "Reduced admin operations time using AI-driven interactions.",
    featured: true,
    published: true
  },
  {
    title: "VS Code AI Code Review Extension",
    subtitle: "Developer tooling extension for AI-powered code reviews",
    description: "A VS Code extension that analyzes pull requests and code changes to provide automated review suggestions.",
    github_url: "https://github.com/ameersohail/vscode-ai-code-review",
    live_demo_url: "https://marketplace.visualstudio.com/",
    tech_stack: "TypeScript, VS Code API, OpenAI",
    challenges: "Built tooling that interprets code context and delivers actionable feedback.",
    achievements: "Streamlined developer reviews with contextual recommendations.",
    featured: true,
    published: true
  }
]
projects.each do |attrs|
  Project.find_or_create_by!(title: attrs[:title]) do |project|
    project.assign_attributes(attrs)
  end
end

achievements = [
  { title: "Rails Upgrades Completed", category: "Architecture", description: "Led multiple app migrations to Rails 8 while preserving production stability.", year: "2025" },
  { title: "Performance Improvements", category: "Optimization", description: "Improved response times across key endpoints using caching and database tuning.", year: "2024" },
  { title: "Production Support Wins", category: "Operations", description: "Delivered rapid issue resolution and reliability improvements under high traffic.", year: "2024" }
]
achievements.each do |attrs|
  Achievement.find_or_create_by!(title: attrs[:title]) do |achievement|
    achievement.assign_attributes(attrs)
  end
end

certifications = [
  { title: "AWS Certified Developer", organization: "Amazon Web Services", issue_date: Date.new(2024, 3, 10), url: "https://example.com/certification/aws", description: "Cloud-native application architecture and deployment." },
  { title: "Rails Certified Professional", organization: "Ruby Association", issue_date: Date.new(2023, 7, 15), url: "https://example.com/certification/rails", description: "Advanced Ruby on Rails application development." }
]
certifications.each do |attrs|
  Certification.find_or_create_by!(title: attrs[:title], organization: attrs[:organization]) do |certification|
    certification.assign_attributes(attrs)
  end
end

categories = [
  { name: "Engineering", slug: "engineering", description: "Technical deep dives and architecture posts." },
  { name: "AI", slug: "ai", description: "Content covering AI implementation and automation." }
]
categories.each do |attrs|
  Category.find_or_create_by!(slug: attrs[:slug]) do |category|
    category.assign_attributes(attrs)
  end
end

tags = %w[Rails AI Automation DevOps Architecture]
tags.each do |name|
  Tag.find_or_create_by!(name: name)
end

blog_posts = [
  {
    title: "Building AI Admin Experiences in Rails",
    slug: "building-ai-admin-experiences-in-rails",
    subtitle: "Modern admin workflows with AI-driven actions and streamlined Rails Admin integration.",
    summary: "A practical guide for adding natural language AI capabilities to your Rails admin experience.",
    body: "<div><p>This blog demonstrates how to extend Rails Admin with AI agents for natural language workflows.</p></div>",
    category: Category.find_by(slug: "ai"),
    tags: [Tag.find_by(name: "Rails"), Tag.find_by(name: "AI"), Tag.find_by(name: "Automation")],
    published_at: 2.days.ago
  },
  {
    title: "Optimizing Rails Apps for Production Performance",
    slug: "optimizing-rails-apps-for-production-performance",
    subtitle: "Performance tuning, SQL optimization, and cache strategies for SaaS applications.",
    summary: "Learn practical performance improvements for Rails applications running in production.",
    body: "<div><p>From database indexing to background jobs, this post covers essential Rails optimizations.</p></div>",
    category: Category.find_by(slug: "engineering"),
    tags: [Tag.find_by(name: "Rails"), Tag.find_by(name: "DevOps"), Tag.find_by(name: "Architecture")],
    published_at: 1.week.ago
  }
]
blog_posts.each do |attrs|
  BlogPost.find_or_create_by!(slug: attrs[:slug]) do |post|
    post.title = attrs[:title]
    post.subtitle = attrs[:subtitle]
    post.summary = attrs[:summary]
    post.category = attrs[:category]
    post.published_at = attrs[:published_at]
    post.body = attrs[:body]
  end.tap do |post|
    post.tags = attrs[:tags].compact
    post.save!
  end
end

testimonials = [
  { name: "Product Lead", role: "Director of Product", company: "SaaS Platform", quote: "Ameer delivered exceptional Rails architecture and execution across every release.", featured: true },
  { name: "Engineering Manager", role: "Head of Engineering", company: "Enterprise SaaS", quote: "He brings clarity, speed, and quality to complex projects.", featured: true }
]
testimonials.each do |attrs|
  Testimonial.find_or_create_by!(name: attrs[:name], company: attrs[:company]) do |testimonial|
    testimonial.assign_attributes(attrs)
  end
end

puts "Seed data has been loaded successfully."
