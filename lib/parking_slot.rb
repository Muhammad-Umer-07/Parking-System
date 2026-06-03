class ParkingSlot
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
    case vehicle_size
    when :small
      [:small, :medium, :large].include?(@size)
    when :medium
      [:medium, :large].include?(@size)
    when :large
      @size == :large
    else
      false
    end
  end
  
  def park(vehicle)
    @parked_vehicle = vehicle
  end
  
  def release
    @parked_vehicle = nil
  end
end
