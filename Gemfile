source "https://rubygems.org"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 8.1.4"
# The modern asset pipeline for Rails [https://github.com/rails/propshaft]
gem "propshaft", "~> 1.3"
# precompile scss sass sintaxis [https://github.com/rails/dartsass-rails]
gem "dartsass-rails", "~> 0.5.1"
# Use postgresql as the database for Active Record
gem "pg", "~> 1.7"
# Use sqlite3 as the database for Active Record
gem "sqlite3", ">= 2.1"
# Use the Puma web server [https://github.com/puma/puma]
gem "puma", "~> 7.0"
# Use JavaScript with ESM import maps [https://github.com/rails/importmap-rails]
gem "importmap-rails", "~> 2.2"
# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails", "~> 2.0.23"
# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails", "~> 1.3.4"
# Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem "jbuilder", "~> 2.15"

# Bigdecimal set [https://github.com/ruby/bigdecimal]
gem "bigdecimal", "~> 4.1"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ mingw mswin x64_mingw jruby ]

# Use the database-backed adapters for Rails.cache, Active Job, and Action Cable
gem "solid_cache", "~> 1.0.10"
gem "solid_queue", "~> 1.7"
gem "solid_cable", "~> 3.0.12"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", "~> 1.26", require: false

# Deploy this application anywhere as a Docker container [https://kamal-deploy.org]
gem "kamal", "~> 2.12", require: false

# Add HTTP asset caching/compression and X-Sendfile acceleration to Puma [https://github.com/basecamp/thruster/]
gem "thruster", "~> 0.1.28", require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
gem "image_processing", "~> 1.2"

# Decorate object from views [https://github.com/drapergem/draper]
gem "draper", "~> 4.0.6"

# Bootstrap custom style [https://github.com/twbs/bootstrap-rubygem/blob/main/assets/stylesheets/_bootstrap.scss]
gem "bootstrap", "~> 5.3.8"
gem "popper_js"

# Search indexis ibject from find object to form [https://github.com/pat/thinking-sphinx]
gem "mysql2",          "~> 0.5.7",    platform: :ruby
gem "jdbc-mysql",      "~> 5.1.35", platform: :jruby
gem "thinking-sphinx", "~> 5.5"

# Cron jobs in Ruby [https://github.com/javan/whenever]
gem "whenever", "~> 1.1", require: false

# Inernationalization locale [https://github.com/svenfuchs/rails-i18n]
gem "rails-i18n", "~> 8.1"

# Authenticate build [https://github.com/heartcombo/devise]
gem "devise-i18n", "~> 1.15.0"
gem "devise", "~> 4.9"

# Authorize user to resource [https://github.com/CanCanCommunity/cancancan]
gem "cancancan", "~> 3.7"

# Security data table migration structure [https://github.com/ankane/strong_migrations]
gem "strong_migrations", "~> 2.3"

# Breadcrimbs genrated [https://github.com/weppos/breadcrumbs_on_rails]
gem "breadcrumbs_on_rails", "~> 4.1.0"

# Paginator for Ruby webapps [https://github.com/kaminari/kaminari]
gem "kaminari", "~> 1.3"

# Analitics ActiveStorage Dashboard [https://github.com/giovapanasiti/active_storage_dashboard]
gem "active_storage_dashboard", "~> 0.1.8"

# Additional dinamic fields [https://github.com/nathanvda/cocoon]
# gem "cocoon", "~> 1.2.15"

# Additional dynamic fields with globalize [https://github.com/globalize/globalize]
gem "globalize", "~> 7.1"

# Adds sitmap and robots.txt [https://github.com/kjvarga/sitemap_generator]
gem "sitemap_generator", "~> 6.3"


# Throttling, IP-blocking, fail2ban для Rack [https://github.com/rack/rack-attack]
gem "rack-attack", ">= 6.7"

# Honeypot + проверка времени заполнения для форм входа/регистрации [https://github.com/markets/invisible_captcha]
gem "invisible_captcha", "~> 2.3"

group :development, :test do
  # Strong veribles from secret key [https://github.com/bkeepers/dotenv]
  gem "dotenv-rails", "~> 3.2"

  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri mingw mswin x64_mingw ], require: "debug/prelude"

  # Static analysis for security vulnerabilities [https://brakemanscanner.org/]
  gem "brakeman", "~> 8.1", require: false

  # Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
  gem "rubocop-rails-omakase", "~> 1.1", require: false

  # Advanced test [https://github.com/rspec/rspec-rails]
  gem "rspec-rails", "~> 8.1"

  # Fabrica bot [https://github.com/thoughtbot/factory_bot_rails]
  gem "factory_bot_rails", "~> 6.5"

  # Open and imulate email send [https://github.com/ryanb/letter_opener]
  gem "letter_opener", "~> 1.10"

  # Check code for best practices [https://github.com/flyerhzm/rails_best_practices]
  gem "rails_best_practices", ">= 1.23.4"
end

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem "web-console", "~> 4.3"

  # deployers
  gem "capistrano", "~> 3.20", require: false
  gem "capistrano-bundler", "~> 2.2", require: false
  gem "capistrano-rails", "~> 1.7", require: false
  gem "capistrano-rvm", "~> 0.1.2", require: false
  gem "capistrano-sidekiq", "~> 2.3.1", require: false
  # gem 'capistrano3-unicorn', require: false
  gem "capistrano-passenger", "~> 0.2.1", require: false
end

group :test do
  # Use system testing [https://guides.rubyonrails.org/testing.html#system-testing]
  gem "capybara", "~> 3.40"
  # Use short dsl from test [https://github.com/thoughtbot/shoulda-matchers]
  gem "shoulda-matchers", "~> 6.0"
  gem "rails-controller-testing", "~> 1.0.5"

  # Show how many covvere test app [https://github.com/simplecov-ruby/simplecov]
  gem "simplecov", "~> 0.22.0", require: false

  # Ceaned test db [https://github.com/DatabaseCleaner/database_cleaner-active_record]
  gem "database_cleaner-active_record", "~> 2.2"

  # Broser automation framework and ecosystem [https://github.com/SeleniumHQ/selenium/tree/trunk/rb]
  gem "selenium-webdriver", "~> 4.54"

  # Save and open page from test [https://github.com/copiousfreetime/launchy]
  gem "launchy", "~> 3.1"
end
