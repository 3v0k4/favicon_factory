FROM ruby:4

ARG UNPATH_VERSION=0.1.0

# throw errors if Gemfile has been modified since Gemfile.lock
RUN bundle config --global frozen 1

RUN apt-get update && apt-get install -y \
    libvips \
    libvips-tools && \
    rm -rf /var/lib/apt/lists/*

RUN apt-get update && apt-get install -y imagemagick && \
    rm -rf /var/lib/apt/lists/*

RUN curl --location https://github.com/3v0k4/unpath/releases/download/v$UNPATH_VERSION/unpath-linux-amd64 --output unpath && \
    chmod +x unpath && \
    mv unpath /usr/local/sbin

WORKDIR /usr/src/app

COPY lib/favicon_factory/version.rb ./lib/favicon_factory/version.rb
COPY favicon_factory.gemspec Gemfile Gemfile.lock .
RUN bundle install

COPY . .

CMD ["bin/console"]
