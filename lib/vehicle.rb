# frozen_string_literal: true

# Represents a vehicle attempting to park
class Vehicle
  class InvalidVehicleSizeError < StandardError; end

  # Allowed vehicle sizes
  SIZES = %i[small medium large].freeze

  attr_reader :license_plate, :size

  def initialize(license_plate:, size:)
    # Convert string sizes to symbol and ensure they are valid
    size_sym = size.to_sym.downcase
    raise(InvalidVehicleSizeError, "Invalid size: #{size}") unless SIZES.include?(size_sym)

    @license_plate = license_plate
    @size = size_sym
  end
end
