# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Vehicle do
  describe '#initialize' do
    it 'creates a valid small vehicle' do
      vehicle = Vehicle.new(license_plate: 'S-1', size: :small)
      expect(vehicle.license_plate).to eq('S-1')
      expect(vehicle.size).to eq(:small)
    end

    it 'converts size strings to symbols' do
      vehicle = Vehicle.new(license_plate: 'S-2', size: 'medium')
      expect(vehicle.size).to eq(:medium)
    end

    it 'raises an error for an invalid size' do
      expect do
        Vehicle.new(license_plate: 'X-1', size: :huge)
      end.to raise_error(Vehicle::InvalidVehicleSizeError)
    end
  end
end
