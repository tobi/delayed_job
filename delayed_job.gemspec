# -*- encoding: utf-8 -*-
Gem::Specification.new do |s|
  s.name = "secondrotation-delayed_job" 
  s.version = File.read(File.expand_path('../VERSION', __FILE__)).strip
  s.summary  = "Database-backed asynchronous priority queue system -- Extracted from Shopify"
  s.email    = "tobi@leetsoft.com"
  s.homepage = "http://github.com/tobi/delayed_job/tree/master"
  s.description = "Delated_job (or DJ) encapsulates the common pattern of asynchronously executing longer tasks in the background. It is a direct extraction from Shopify where the job table is responsible for a multitude of core taskgem."
  s.authors  = ["Tobias Lütke"]

  s.has_rdoc = false
  s.rdoc_options = ["--main", "README.textile"]
  s.extra_rdoc_files = ["README.textile"]

  # run git ls-files to get an updated list
  s.files = %w[
    MIT-LICENSE
    README.textile
    delayed_job.gemspec
    init.rb
    lib/delayed_job/job.rb
    lib/delayed_job/message_sending.rb
    lib/delayed_job/performable_method.rb
    lib/delayed_job/worker.rb
    lib/delayed_job.rb
    lib/delayed_job/tasks/jobs.rake
    lib/delayed_job/tasks/tasks.rb
  ]
  s.test_files = %w[
    spec/database.rb
    spec/delayed_method_spec.rb
    spec/job_spec.rb
    spec/story_spec.rb
  ]
  s.require_paths = ["lib"]
  s.executables   = `git ls-files`.split("\n").map{|f| f =~ /^bin\/(.*)/ ? $1 : nil}.compact

  s.add_development_dependency 'rake', '~> 10.1.0'
  s.add_development_dependency "activesupport", '~> 3.0.8'
  s.add_development_dependency "activerecord", '~> 3.0.8'
  s.add_development_dependency "rspec-rails", '~> 1.3.4'
  s.add_development_dependency 'sqlite3'

end