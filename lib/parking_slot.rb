# frozen_string_literal: true

# Represents an individual parking slot in the lot
class ParkingSlot
  class SlotOccupiedError < StandardError; end
  class SlotEmptyError < StandardError; end

  COMPATIBLE_SLOTS = {
    small: %i[small medium large],
    medium: %i[medium large],
    large: %i[large]
  }.freeze

  attr_reader :id, :size, :parked_vehicle

  def initialize(id:, size:)
    @id = id
    @size = size
    @parked_vehicle = nil
  end

  def free?
    @parked_vehicle.nil?
  end

  # Logic to determine if a vehicle fits based on size hierarchy
  def compatible?(vehicle_size)
    COMPATIBLE_SLOTS.fetch(vehicle_size, []).include?(@size)
  end

  # Parks a vehicle in the slot
  def park(vehicle)
    raise(SlotOccupiedError, "Slot #{@id} is already occupied") unless free?

    @parked_vehicle = vehicle
  end

  # Releases the slot
  def release
    raise(SlotEmptyError, "Slot #{@id} is already empty") if free?

    @parked_vehicle = nil
  end
end
