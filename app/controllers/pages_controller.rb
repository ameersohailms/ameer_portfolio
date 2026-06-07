require "open-uri"

class PagesController < ApplicationController
  def home
    @featured_projects = Project.featured.limit(4)
    @testimonials = Testimonial.featured.limit(3)
    @skills = Skill.order(category: :asc, rank: :asc)
    @stats = {
      projects: Project.published.count,
      experience: Experience.published.count,
      certifications: Certification.count,
      blogs: BlogPost.published.count
    }
  end

  def about
    @timeline = Experience.published.includes(:company).order(start_date: :desc)
    @education = SiteSetting.fetch("education")
    @interests = SiteSetting.fetch("interests")
    @technical_expertise = Skill.order(category: :asc, rank: :asc)
  end

  def experience
    @experiences = Experience.published.includes(:company).order(start_date: :desc)
  end

  def skills
    @skills = Skill.order(category: :asc, rank: :asc)
  end

  def projects
    @projects = Project.published.order(created_at: :desc)
  end

  def achievements
    @achievements = Achievement.order(year: :desc)
  end

  def contact
    @contact_message = ContactMessage.new
    @social_links = {
      linkedin: SiteSetting.fetch("linkedin_url"),
      github: SiteSetting.fetch("github_url"),
      whatsapp: SiteSetting.fetch("whatsapp_url"),
      maps: SiteSetting.fetch("google_maps_url")
    }
  end

  def resume
    setting = SiteSetting.find_by(key: "resume")

    if setting&.resume&.attached?
      redirect_to rails_blob_url(setting.resume, disposition: "attachment")
    elsif File.exist?(Rails.root.join("public/resume.pdf"))
      redirect_to "/resume.pdf"
    else
      redirect_to root_path, alert: "Resume is not available yet."
    end
  end

  def profile_image
    remote_url = "https://drive.google.com/uc?export=download&id=1kQlsuujf1Y4jVnbe5myCzwtZ-kn26BUH"
    remote_file = URI.open(remote_url, "rb")
    send_data remote_file.read, type: remote_file.content_type, disposition: "inline"
  rescue StandardError
    head :not_found
  end
end
