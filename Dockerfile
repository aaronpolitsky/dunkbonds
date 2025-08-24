FROM ruby:3.1.6

# Install dependencies
RUN apt-get update -qq && apt-get install -y nodejs postgresql-client

WORKDIR /app
COPY . /app

# Install gems
RUN gem install bundler
RUN bundle install

# Precompile assets (optional, for production)
# RUN bundle exec rake assets:precompile

EXPOSE 3000

CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"]
