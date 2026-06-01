require_relative '../lib/parking_lot' # Load the main parking lot code for testing

RSpec.describe ParkingLot do # Start the test group for the ParkingLot class
  let(:lot_config) { { small: 2, medium: 1, large: 1 } } # Set a standard configuration for our tests
  subject(:parking_lot) { ParkingLot.new(lot_config) } # Create a new lot instance before each test
  
  describe "#initialize" do # Group tests for the setup logic
    it "creates the correct total number of slots" do # Describe what we are testing
      expect(parking_lot.slots.length).to eq(4) # Check if the array length equals our setup total (2+1+1)
    end # End the test block
    
    it "orders slots by ID incrementally" do # Describe the ID test
      ids = parking_lot.slots.map(&:id) # Get an array of all slot IDs
      expect(ids).to eq([1, 2, 3, 4]) # Check if they match our expected sequence
    end # End the test block
  end # End the initialize group
  
  describe "#park_vehicle" do # Group tests for the parking logic
    context "when parking a small vehicle" do # Sub-group for small car scenarios
      it "parks in the first available small slot (Efficiency Rule)" do # Describe the efficiency test
        slot_id = parking_lot.park_vehicle("SMALL-1", :small) # Try parking a small car
        expect(slot_id).to eq(1) # It should land in the first small slot
      end # End the test block
      
      it "parks in a medium slot if all small slots are full" do # Describe the overflow test
        parking_lot.park_vehicle("S1", :small) # Fill small slot 1
        parking_lot.park_vehicle("S2", :small) # Fill small slot 2
        slot_id = parking_lot.park_vehicle("S3", :small) # Small car should now go to the medium slot
        expect(slot_id).to eq(3) # Check if it used slot 3
      end # End the test block
    end # End the context block
    
    context "when parking a large vehicle" do # Sub-group for large car scenarios
      it "can only park in a large slot" do # Describe the restriction test
        slot_id = parking_lot.park_vehicle("LARGE-1", :large) # Try parking a large car
        expect(slot_id).to eq(4) # It should skip small and medium slots and use slot 4
      end # End the test block
      
      it "raises an error if no large slots are free" do # Describe the failure test
        parking_lot.park_vehicle("L1", :large) # Fill the only large slot
        expect { # Expect an error to happen...
          parking_lot.park_vehicle("L2", :large) # ...when trying to park another large car
        }.to raise_error(ParkingLotFullError) # Confirm the specific error was raised
      end # End the test block
    end # End the context block
  end # End the park_vehicle group
  
  describe "#release_slot" do # Group tests for freeing slots
    it "successfully frees up a parked slot" do # Describe the success test
      slot_id = parking_lot.park_vehicle("TEST-1", :small) # Park a car to occupy a slot
      expect(parking_lot.release_slot(slot_id)).to be true # Releasing should return true
      slot = parking_lot.slots.find { |s| s.id == slot_id } # Find the slot again
      expect(slot.free?).to be true # Check if it is now actually free
    end # End the test block
    
    it "raises an error for an invalid slot ID" do # Describe the ID error test
      expect { # Expect an error to happen...
        parking_lot.release_slot(999) # ...when using an ID that doesn't exist
      }.to raise_error(SlotNotFoundError) # Confirm the specific error
    end # End the test block
  end # End the release_slot group
end # End the RSpec.describe block
