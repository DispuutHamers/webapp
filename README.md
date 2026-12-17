# Hamers zonder Sikkel
webapp voor https://zondersikkel.nl/

# Prerequisites
- [Ruby](.ruby-version) (the version in `.ruby-version`)
- libvips, for image variants (`brew install vips` on macOS)

No Node.js or Yarn needed: JavaScript is served with importmaps and CSS is built with the Tailwind standalone binary.

# Setting up a development environment
- Install the Ruby version specified in `.ruby-version` (e.g. with mise or rbenv)
- Run `bin/setup` to install gems, prepare the database and start the server
- Afterwards, start the app with `bin/dev` (Rails server + Tailwind watcher)
- You can now connect to localhost:3000 to see a local instance of the web app
- credentials for logging in locally are: dev@zondersikkel.nl:12345678

# Tests and checks
- `bin/rails test:all` runs all tests, including system tests (headless Chrome)
- `bin/rubocop`, `bin/brakeman`, `bin/bundler-audit` and `bin/importmap audit` run the linters and security scans that CI runs

# JavaScript packages
Packages are pinned in `config/importmap.rb` and vendored in `vendor/javascript`. Add or update one with `bin/importmap pin <package>`.

# Deploying to production
- The app is deployed with Kamal.
- Automatic deployments are set up for the master branch.
