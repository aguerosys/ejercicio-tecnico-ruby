ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "active_support/testing/autorun"
require "action_dispatch/testing/integration"

module ActiveSupport
  class TestCase
    parallelize(workers: :number_of_processors)
  end
end
