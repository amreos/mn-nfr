# Be sure to restart your server when you modify this file.

# Read more: https://github.com/cyu/rack-cors

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    # For development, we allow all origins. 
    # In production, you should change "*" to your app's actual domain.
    origins "*"

    resource "*",
      headers: :any,
      # Exposing the Authorization header is REQUIRED for devise-jwt 
      # so the Flutter app can read the token upon login.
      expose: ["Authorization"],
      methods: [:get, :post, :put, :patch, :delete, :options, :head]
  end
end