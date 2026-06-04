# frozen_string_literal: true

require 'simplecov'

# Standard SimpleCov configuration for 100% coverage check
SimpleCov.start do
  add_filter '/spec/' # Don't track coverage for tests themselves
end

# Check for 100% coverage
SimpleCov.minimum_coverage 100

require_relative '../lib/parking_lot'
require_relative '../lib/vehicle'
require_relative '../lib/parking_slot'
