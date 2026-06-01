require_relative 'vehicle' # Import the vehicle definition
require_relative 'parking_slot' # Import the parking slot definition
require_relative 'errors' # Import our custom error definitions

class ParkingLot # Begin the main ParkingLot manager class
  attr_reader :slots # This allows us to access the list of all slots
  
  def initialize(slot_counts) # Setup the parking lot with a configuration of slots
    @slots = [] # Create an empty array to store our slot objects
    slot_id = 1 # Start counting slot IDs from 1
    
    slot_counts.each do |size, count| # For every size (small, etc.) in our config...
      count.times do # Repeat for the number of slots requested...
        @slots << ParkingSlot.new(id: slot_id, size: size.to_sym) # Create and add a new slot
        slot_id += 1 # Move to the next ID for the next slot
      end # End the times loop
    end # End the each loop
  end # End the initialize method
  
  def park_vehicle(license_plate, size) # Method to find a spot and park a vehicle
    vehicle = Vehicle.new(license_plate: license_plate, size: size) # Create a new Vehicle object
    
    eligible_slots = @slots.select { |slot| slot.free? && slot.compatible?(vehicle.size) } # Find all free spots that fit
    
    if eligible_slots.empty? # If no spots were found...
      raise ParkingLotFullError, "No available slots" # Tell the user the lot is full
    end # End the if statement
    
    size_priority = { small: 1, medium: 2, large: 3 } # Define an order to sort by slot size
    
    best_slot = eligible_slots.min_by do |slot| # Find the "best" slot based on rules...
      [size_priority[slot.size], slot.id] # Smallest size first, then lowest ID
    end # End the min_by block
    
    best_slot.park(vehicle) # Park the vehicle in the best slot found
    best_slot.id # Return the ID of the slot used
  end # End the park_vehicle method
  
  def release_slot(slot_id) # Method to free up a slot using its ID
    slot = @slots.find { |s| s.id == slot_id } # Find the slot in our array by its ID
    
    if slot.nil? # If no such slot exists...
      raise SlotNotFoundError, "Slot not found" # Tell the user the ID is invalid
    end # End the if statement
    
    if slot.free? # If the slot is already empty...
      raise SlotAlreadyEmptyError, "Slot is empty" # Tell the user there is nothing to release
    end # End the if statement
    
    slot.release # Empty the slot
    true # Return true to show success
  end # End the release_slot method
  
  def status # Method to get a summary of all parking spots
    @slots.map do |slot| # Transform each slot object into a summary hash
      { # Start a new hash for this slot
        slot_id: slot.id, # Include the slot's ID
        size: slot.size, # Include the slot's size
        status: slot.free? ? "Free" : "Occupied", # Show "Free" or "Occupied"
        vehicle: slot.free? ? "None" : slot.parked_vehicle.license_plate # Show plate or "None"
      } # End the hash
    end # End the map block
  end # End the status method
end # End the ParkingLot class
