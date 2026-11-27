# frozen_string_literal: true

# The editor's stylesheet is built and committed (app/assets/builds/maglev/tailwind.css), so assets:precompile no longer
# runs maglev:tailwindcss:build, which fetches tailwindcss-ruby with bundler/inline and writes into the gem's own
# directory. A host that adds classes through config.tailwindcss_folders runs the task itself.
