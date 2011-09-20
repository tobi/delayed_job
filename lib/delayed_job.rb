autoload :ActiveRecord, 'active_record'

require File.dirname(__FILE__) + '/delayed_job/message_sending'
require File.dirname(__FILE__) + '/delayed_job/performable_method'
require File.dirname(__FILE__) + '/delayed_job/job'
require File.dirname(__FILE__) + '/delayed_job/worker'

Object.send(:include, Delayed::MessageSending)   
Module.send(:include, Delayed::MessageSending::ClassMethods)

if defined?(Merb::Plugins)
  Merb::Plugins.add_rakefiles File.dirname(__FILE__) / '..' / 'tasks' / 'tasks'
end
