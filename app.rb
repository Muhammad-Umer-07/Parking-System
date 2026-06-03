require 'sinatra'
require_relative 'lib/parking_lot'

# Simple Sinclair-style web server for the Parking Lot System
PARKING_LOT = ParkingLot.new({ small: 3, medium: 2, large: 1 })

get '/' do
  @status = PARKING_LOT.status
  erb :index
end

post '/park' do
  plate = params[:plate]
  size = params[:size].to_sym
  
  begin
    PARKING_LOT.park_vehicle(plate, size)
    @message = "Successfully parked #{plate}!"
  rescue ParkingLot::Error => e
    @message = "Error: #{e.message}"
  end
  
  @status = PARKING_LOT.status
  erb :index
end

post '/release' do
  slot_id = params[:slot_id].to_i
  
  begin
    PARKING_LOT.release_slot(slot_id)
    @message = "Slot #{slot_id} is now free!"
  rescue ParkingLot::Error => e
    @message = "Error: #{e.message}"
  end
  
  @status = PARKING_LOT.status
  erb :index
end
