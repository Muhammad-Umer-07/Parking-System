# frozen_string_literal: true

require('sinatra')
require_relative('lib/parking_lot')

# Simple Sinclair-style web server for the Parking Lot System
PARKING_LOT = ParkingLot.new({ small: 3, medium: 2, large: 1 })

get '/' do
  @status = PARKING_LOT.status
  erb(:index)
end

post '/park' do
  plate = params[:plate].to_s.strip
  size_param = params[:size].to_s.strip

  if plate.empty? || size_param.empty?
    @message = 'Error: License plate and vehicle size are required.'
  else
    begin
      PARKING_LOT.park_vehicle(plate, size_param.to_sym)
      @message = "Successfully parked #{plate}!"
    rescue ParkingLot::Error, Vehicle::InvalidVehicleSizeError => e
      @message = "Error: #{e.message}"
    end
  end

  @status = PARKING_LOT.status
  erb(:index)
end

post '/release' do
  slot_id_param = params[:slot_id].to_s.strip

  if slot_id_param.empty?
    @message = 'Error: Slot ID is required.'
  else
    begin
      slot_id = slot_id_param.to_i
      PARKING_LOT.release_slot(slot_id)
      @message = "Slot #{slot_id} is now free!"
    rescue ParkingLot::Error => e
      @message = "Error: #{e.message}"
    end
  end

  @status = PARKING_LOT.status
  erb(:index)
end
