# frozen_string_literal: true

require_relative 'parking_slot'
require_relative 'vehicle'

# Handles the core logic for parking and releasing vehicles in slots
class ParkingLot
  # Custom error classes internalized for better project structure
  class Error < StandardError; end
  class FullError < Error; end
  class SlotNotFoundError < Error; end
  class SlotAlreadyEmptyError < Error; end

  # Priority for choosing the smallest compatible slot
  SIZE_PRIORITY = { small: 1, medium: 2, large: 3 }.freeze
  FREE_STATUS = 'Free'
  OCCUPIED_STATUS = 'Occupied'
  NO_VEHICLE = 'None'

  attr_reader :slots

  def initialize(slot_counts)
    sizes = slot_counts.flat_map { |size, count| [size.to_sym] * count }
    @slots = sizes.map.with_index(1) { |size, id| ParkingSlot.new(id: id, size: size) }
  end

  # Method to find the most efficient slot (smallest available)
  def park_vehicle(license_plate, size)
    eligible_slots = @slots.select { |slot| slot.free? && slot.compatible?(size.to_sym) }

    raise(FullError) if eligible_slots.empty?

    # Selecting the smallest compatible slot, then by proximity (ID)
    best_slot = eligible_slots.min_by do |slot|
      [SIZE_PRIORITY.fetch(slot.size), slot.id]
    end

    vehicle = Vehicle.new(license_plate: license_plate, size: size)
    best_slot.park(vehicle)
    best_slot.id
  end

  def release_slot(slot_id)
    slot = @slots.find { |s| s.id == slot_id }

    raise(SlotNotFoundError) if slot.nil?
    raise(SlotAlreadyEmptyError) if slot.free?

    slot.release
  end

  def status
    @slots.map do |slot|
      {
        slot_id: slot.id,
        size: slot.size,
        status: slot.free? ? FREE_STATUS : OCCUPIED_STATUS,
        vehicle: slot.free? ? NO_VEHICLE : slot.parked_vehicle.license_plate
      }
    end
  end
end
