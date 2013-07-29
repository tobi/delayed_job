#!/bin/env ruby
# encoding: utf-8
require 'psych'
require 'rubygems'
require 'rake'

begin
  require 'jeweler'
  Jeweler::Tasks.new do |gem|
    gem.name = "secondrotation-delayed_job"
    gem.summary  = "Database-backed asynchronous priority queue system -- Extracted from Shopify"
    gem.email    = "tobi@leetsoft.com"
    gem.homepage = "http://github.com/tobi/delayed_job/tree/master"
    gem.description = "Delated_job (or DJ) encapsulates the common pattern of asynchronously executing longer tasks in the background. It is a direct extraction from Shopify where the job table is responsible for a multitude of core taskgem."
    gem.authors  = ["Tobias Lütke"]

    # gem.bindir = "bin"
    # gem.executables = ["delayed_job"]
    # gem.default_executable = "delayed_job"

    gem.has_rdoc = false
    gem.rdoc_options = ["--main", "README.textile"]
    gem.extra_rdoc_files = ["README.textile"]

    # run git ls-files to get an updated list
    gem.files = %w[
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
    gem.test_files = %w[
      spec/database.rb
      spec/delayed_method_spec.rb
      spec/job_spec.rb
      spec/story_spec.rb
    ]
  end
rescue LoadError
  puts "Jeweler (or a dependency) not available. Install it with: gem install jeweler"
end


require 'spec'
require 'spec/rake/spectask'

Spec::Rake::SpecTask.new(:spec) do |t|
  opts = File.join(File.dirname(__FILE__), "spec", 'spec.opts')
  t.spec_opts << '--options' << opts if File.exists?(opts)
  t.spec_files = Dir.glob('spec/**/*_spec.rb')
end

task :default => :spec