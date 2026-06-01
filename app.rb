require 'sinatra' # Load the Sinatra web framework
require_relative 'lib/parking_lot' # Load our core parking lot logic

# We initialize our parking lot with a default configuration.
# In a real app, this might come from a database, but here we keep it simple.
PARKING_LOT = ParkingLot.new({ small: 3, medium: 2, large: 1 }) # Create 3 small, 2 medium, and 1 large slot

# This route handles the home page (where we see the parking lot status).
get '/' do # When the user visits http://localhost:4567/
  @status = PARKING_LOT.status # Get the current state of all slots
  erb :index # Render the 'views/index.erb' file
end # End the home route

# This route handles the "Park" action when a form is submitted.
post '/park' do # When the user submits the park form
  plate = params[:plate] # Get the license plate from the form data
  size = params[:size].to_sym # Get the vehicle size from the form data
  
  begin # Start a block to catch any parking errors
    PARKING_LOT.park_vehicle(plate, size) # Try to park the vehicle
    @message = "Successfully parked #{plate}!" # Set a success message
  rescue ParkingLotError => e # Catch our custom parking exceptions
    @message = "Error: #{e.message}" # Set an error message if it fails
  end # End the error handling
  
  @status = PARKING_LOT.status # Refresh the status
  erb :index # Show the page again with the message and status
end # End the park route

# This route handles the "Release" action when an ID is provided.
post '/release' do # When the user submits the release form
  slot_id = params[:slot_id].to_i # Get the slot ID from the form and convert to integer
  
  begin # Start a block for error handling
    PARKING_LOT.release_slot(slot_id) # Try to free the slot
    @message = "Slot #{slot_id} is now free!" # Set success message
  rescue ParkingLotError => e # Catch errors like 'Slot Not Found'
    @message = "Error: #{e.message}" # Set error message
  end # End error handling
  
  @status = PARKING_LOT.status # Refresh the status
  erb :index # Show the page again
end # End the release route
