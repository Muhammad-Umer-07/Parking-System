class Vehicle
  # Allowed vehicle sizes
  SIZES = [:small, :medium, :large].freeze
  
  attr_reader :license_plate, :size
  
  def initialize(license_plate:, size:)
    # Convert string sizes to symbol and ensure they are valid
    size_sym = size.to_sym.downcase
    unless SIZES.include?(size_sym)
       raise ParkingLot::InvalidVehicleSizeError, "Invalid size: #{size}"
    end
    
    @license_plate = license_plate
    @size = size_sym
  end
end