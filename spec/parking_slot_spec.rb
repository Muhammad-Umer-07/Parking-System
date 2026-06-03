require 'spec_helper'

RSpec.describe ParkingSlot do
  let(:slot) { ParkingSlot.new(id: 1, size: :medium) }
  
  describe "#initialize" do
    it "sets the correct attributes" do
      expect(slot.id).to eq(1)
      expect(slot.size).to eq(:medium)
    end
    
    it "starts as free" do
      expect(slot.free?).to be true
    end
  end
  
  describe "#compatible?" do
    it "is compatible with same-size vehicles" do
      expect(slot.compatible?(:medium)).to be true
    end
    
    it "is compatible with smaller vehicles" do
      expect(slot.compatible?(:small)).to be true
    end
    
    it "is not compatible with larger vehicles" do
      expect(slot.compatible?(:large)).to be false
    end

    it "is not compatible with unknown sizes" do
      expect(slot.compatible?(:unknown)).to be false
    end
  end
  
  describe "#park" do
    it "assigns a vehicle to the slot" do
      vehicle = Vehicle.new(license_plate: "TEST", size: :medium)
      slot.park(vehicle)
      expect(slot.parked_vehicle).to eq(vehicle)
      expect(slot.free?).to be false
    end
  end
  
  describe "#release" do
    it "makes the slot free again" do
      vehicle = Vehicle.new(license_plate: "TEST", size: :medium)
      slot.park(vehicle)
      slot.release
      expect(slot.free?).to be true
      expect(slot.parked_vehicle).to be_nil
    end
  end
end
