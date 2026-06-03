require_relative 'vehicle'
require_relative 'parking_slot'

class ParkingLot
  # Custom error classes internalized for better project structure
  class Error < StandardError; end
  class FullError < Error; end
  class SlotNotFoundError < Error; end
  class SlotAlreadyEmptyError < Error; end
  class InvalidVehicleSizeError < Error; end

  attr_reader :slots
  
  def initialize(slot_counts)
    @slots = []
    slot_id = 1
    
    slot_counts.each do |size, count|
      count.times do
        @slots << ParkingSlot.new(id: slot_id, size: size.to_sym)
        slot_id += 1
      end
    end
  end
  
  # Method to find the most efficient slot (smallest available)
  def park_vehicle(license_plate, size)
    vehicle = Vehicle.new(license_plate: license_plate, size: size)
    
    eligible_slots = @slots.select { |slot| slot.free? && slot.compatible?(vehicle.size) }
    
    raise FullError if eligible_slots.empty?
    
    size_priority = { small: 1, medium: 2, large: 3 }
    
    # Selecting the smallest compatible slot, then by proximity (ID)
    best_slot = eligible_slots.min_by do |slot|
      [size_priority[slot.size], slot.id]
    end
    
    best_slot.park(vehicle)
    best_slot.id
  end
  
  def release_slot(slot_id)
    slot = @slots.find { |s| s.id == slot_id }
    
    raise SlotNotFoundError if slot.nil?
    raise SlotAlreadyEmptyError if slot.free?
    
    slot.release
    true
  end
  
  def status
    @slots.map do |slot|
      {
        slot_id: slot.id,
        size: slot.size,
        status: slot.free? ? "Free" : "Occupied",
        vehicle: slot.free? ? "None" : slot.parked_vehicle.license_plate
      }
    end
  end
end
