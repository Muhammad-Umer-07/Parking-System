require_relative '../lib/parking_slot' # Load the parking slot class code for testing
require_relative '../lib/vehicle' # Load the vehicle class code for testing

RSpec.describe ParkingSlot do # Start the test group for the ParkingSlot class
  let(:slot) { ParkingSlot.new(id: 1, size: :medium) } # Setup a medium slot for the tests
  
  describe "#initialize" do # Group tests for the setup of a slot
    it "sets the correct attributes" do # Test if id and size are set correctly
      expect(slot.id).to eq(1) # Check the ID
      expect(slot.size).to eq(:medium) # Check the size
    end # End the test block
    
    it "starts as free" do # Test the initial state of a slot
      expect(slot.free?).to be true # It should have no vehicle at start
    end # End the test block
  end # End the initialize group
  
  describe "#compatible?" do # Group tests for the size-fitting logic
    it "is compatible with same-size vehicles" do # Test for exact matches
      expect(slot.compatible?(:medium)).to be true # Medium vehicle in medium slot
    end # End the test block
    
    it "is compatible with smaller vehicles" do # Test for small vehicles in medium slots
      expect(slot.compatible?(:small)).to be true # Small vehicle in medium slot
    end # End the test block
    
    it "is not compatible with larger vehicles" do # Test for large vehicles in medium slots
      expect(slot.compatible?(:large)).to be false # Large vehicle in medium slot
    end # End the test block
  end # End the compatible? group
  
  describe "#park" do # Group tests for placing a vehicle in a slot
    it "assigns a vehicle to the slot" do # Test the assignment logic
      vehicle = Vehicle.new(license_plate: "TEST", size: :medium) # Create a vehicle
      slot.park(vehicle) # Park it in the slot
      expect(slot.parked_vehicle).to eq(vehicle) # Check if the slot holds it
      expect(slot.free?).to be false # Confirm the slot is no longer free
    end # End the test block
  end # End the park group
  
  describe "#release" do # Group tests for removing a vehicle
    it "makes the slot free again" do # Test the removal logic
      vehicle = Vehicle.new(license_plate: "TEST", size: :medium) # Create a vehicle
      slot.park(vehicle) # Park it first
      slot.release # Now release it
      expect(slot.free?).to be true # Confirm the slot is free
      expect(slot.parked_vehicle).to be_nil # Check if the vehicle was removed
    end # End the test block
  end # End the release group
end # End the RSpec.describe block
