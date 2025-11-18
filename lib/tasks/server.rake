namespace :dev do
  desc "Precompile assets and start server"
  task :server do
    puts "Precompiling assets..."
    system("bin/rails assets:precompile")
    puts "Starting server..."
    system("bin/rails server")
  end
end
