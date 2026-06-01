class ParkingSlot # We start defining our ParkingSlot class here
  attr_reader :id # This property lets us see the unique ID of the slot
  attr_reader :size # This property lets us see the size category of the slot
  attr_reader :parked_vehicle # This property holds the vehicle currently in the slot
  
  def initialize(id:, size:) # The constructor method that sets up a new slot
    @id = id # Assign the unique ID to this slot
    @size = size # Assign the size (small, medium, or large) to this slot
    @parked_vehicle = nil # By default, a new slot starts as empty (nil)
  end # End the initialize method
  
  def free? # A method to check if the slot is currently empty
    @parked_vehicle.nil? # Returns true if there is no vehicle, false otherwise
  end # End the free? method
  
  def compatible?(vehicle_size) # A method to see if a specific vehicle fits in this slot
    case vehicle_size # We check the size of the vehicle
    when :small # If the vehicle is small...
      [:small, :medium, :large].include?(@size) # It fits in any slot size
    when :medium # If the vehicle is medium...
      [:medium, :large].include?(@size) # It fits in medium or large slots
    when :large # If the vehicle is large...
      @size == :large # It only fits in large slots
    else # If the size is something else...
      false # It is not compatible
    end # End the case statement
  end # End the compatible? method
  
  def park(vehicle) # A method to place a vehicle into this slot
    @parked_vehicle = vehicle # Assign the vehicle object to this slot
  end # End the park method
  
  def release # A method to remove the vehicle from this slot
    @parked_vehicle = nil # Set the parked vehicle back to nothing (nil)
  end # End the release method
end # End the ParkingSlot class
