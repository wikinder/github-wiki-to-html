FROM ruby:4.0.5
RUN apt-get update && apt-get install -y cmake nodejs npm
WORKDIR /app
COPY Gemfile Gemfile.lock package.json package-lock.json /app
RUN bundle install && npm install
COPY . /app
CMD ["bash"]
