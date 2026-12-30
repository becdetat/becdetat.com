# Ruby must stay below 3.2: the locked liquid 4.0.3 calls a method removed there.
FROM ruby:3.1-alpine AS base
RUN apk add --no-cache build-base libffi-dev
WORKDIR /site
COPY Gemfile Gemfile.lock ./
RUN bundle config set --global frozen true && bundle install --jobs 4

# Local preview: docker-compose.yaml mounts the repo over /site.
FROM base AS dev
EXPOSE 4000 35729
CMD ["bundle", "exec", "jekyll", "serve", "--force_polling", "--livereload", "--host", "0.0.0.0", "--trace"]

FROM base AS build
COPY . .
RUN JEKYLL_ENV=production bundle exec jekyll build --destination /out

# Production: static files only.
FROM nginx:stable-alpine
COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /out /usr/share/nginx/html
RUN nginx -t
