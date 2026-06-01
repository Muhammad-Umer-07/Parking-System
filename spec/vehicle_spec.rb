require_relative '../lib/vehicle' # Load the vehicle class code for testing
require_relative '../lib/errors' # Load our custom errors for testing

RSpec.describe Vehicle do # Start the test group for the Vehicle class
  describe "#initialize" do # Group tests for the setup of a vehicle
    it "creates a valid small vehicle" do # Test for a successful small vehicle creation
      vehicle = Vehicle.new(license_plate: "S-1", size: :small) # Create a new small vehicle
      expect(vehicle.license_plate).to eq("S-1") # Check if the plate was saved correctly
      expect(vehicle.size).to eq(:small) # Check if the size was saved correctly
    end # End the test block
    
    it "converts size strings to symbols" do # Test for automatic string-to-symbol conversion
      vehicle = Vehicle.new(license_plate: "S-2", size: "medium") # Use a string instead of a symbol
      expect(vehicle.size).to eq(:medium) # Check if it became a symbol
    end # End the test block
    
    it "raises an error for an invalid size" do # Test for the size validation logic
      expect { # Expect an exception to be thrown...
        Vehicle.new(license_plate: "X-1", size: :huge) # ...when an invalid size is passed
      }.to raise_error(InvalidVehicleSizeError) # Confirm the specific error type
    end # End the test block
  end # End the initialize group
end # End the RSpec.describe block
