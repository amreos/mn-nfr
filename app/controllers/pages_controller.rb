class PagesController < ApplicationController
  def privacy_policy
    # Explicitly read and render the ERB file as raw HTML
    html_content = File.read(Rails.root.join('app', 'views', 'pages', 'privacy_policy.html.erb'))
    
    # Process the <%= Time.current.year %> embedded ruby tag manually
    rendered_html = ERB.new(html_content).result(binding)

    render html: rendered_html.html_safe
  end
end