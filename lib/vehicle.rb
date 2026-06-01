class Vehicle # We start defining our Vehicle class here
  SIZES = [:small, :medium, :large].freeze # Create a fixed list of allowed vehicle sizes
  
  attr_reader :license_plate # This creates a method to read the vehicle's plate
  attr_reader :size # This creates a method to read the vehicle's size
  
  def initialize(license_plate:, size:) # The constructor method that sets up a new vehicle
    unless SIZES.include?(size.to_sym.downcase) # Check if the size provided is in our allowed list
       raise InvalidVehicleSizeError, "Invalid size: #{size}" # Stop if the size is not allowed
    end # End the 'unless' check
    
    @license_plate = license_plate # Store the license plate in an instance variable
    @size = size.to_sym.downcase # Store the size as a symbol for consistent use
  end # End the initialize method
end # End the Vehicle class
