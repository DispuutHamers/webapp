# Pin npm packages by running ./bin/importmap

pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers"

# Served by the Rails gems themselves, so they stay in sync with Rails.
pin "@rails/activestorage", to: "activestorage.esm.js"
pin "@rails/actiontext", to: "actiontext.esm.js"
pin "trix"

pin "tailwindcss-stimulus-components" # @6.1.4
pin "@fortawesome/fontawesome-free/js/all.js", to: "@fortawesome--fontawesome-free--js--all.js.js" # @6.7.2
pin "flatpickr" # @4.6.13
