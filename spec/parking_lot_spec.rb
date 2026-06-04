# frozen_string_literal: true

require 'spec_helper'

RSpec.describe ParkingLot do
  let(:lot_config) { { small: 2, medium: 1, large: 1 } }
  subject(:parking_lot) { ParkingLot.new(lot_config) }

  describe '#initialize' do
    it 'creates the correct total number of slots' do
      expect(parking_lot.slots.length).to eq(4)
    end

    it 'orders slots by ID incrementally' do
      expect(parking_lot.slots.map(&:id)).to eq([1, 2, 3, 4])
    end
  end

  describe '#park_vehicle' do
    context 'small vehicle' do
      it 'parks in the first available smallest slot' do
        expect(parking_lot.park_vehicle('S1', :small)).to eq(1)
      end

      it 'overflows to medium if small is full' do
        2.times { |i| parking_lot.park_vehicle("S#{i}", :small) }
        expect(parking_lot.park_vehicle('S3', :small)).to eq(3)
      end
    end

    context 'large vehicle' do
      it 'can only use large slots' do
        expect(parking_lot.park_vehicle('L1', :large)).to eq(4)
      end

      it 'raises FullError if no large slots remain' do
        parking_lot.park_vehicle('L1', :large)
        expect { parking_lot.park_vehicle('L2', :large) }.to raise_error(ParkingLot::FullError)
      end
    end
  end

  describe '#release_slot' do
    it 'successfully frees a slot' do
      id = parking_lot.park_vehicle('T1', :small)
      parking_lot.release_slot(id)
      expect(parking_lot.slots.find { |s| s.id == id }.free?).to be(true)
    end

    it 'raises error for invalid ID' do
      expect { parking_lot.release_slot(99) }.to raise_error(ParkingLot::SlotNotFoundError)
    end

    it 'raises error for already empty slot' do
      expect { parking_lot.release_slot(1) }.to raise_error(ParkingLot::SlotAlreadyEmptyError)
    end
  end

  describe '#status' do
    it 'returns correct slot occupancy data' do
      parking_lot.park_vehicle('V1', :small)
      status = parking_lot.status
      expect(status.first[:vehicle]).to eq('V1')
    end
  end
end
