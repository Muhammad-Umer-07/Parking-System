require_relative 'lib/parking_lot' # Load our parking lot system code

begin # Start a safe block to handle any errors that might happen
  puts "--- INITIALIZING PARKING LOT ---" # Print a header for the setup phase
  config = { small: 3, medium: 2, large: 1 } # Define our desired parking lot layout
  parking_lot = ParkingLot.new(config) # Create our parking lot object
  puts "Parking Lot initialized with: #{config.inspect}" # Show the user what we created
  puts # Print a blank line for readability
  
  puts "--- PARKING VEHICLES ---" # Print a header for the parking phase
  id1 = parking_lot.park_vehicle("ABC-123", :small) # Park a small car
  puts "Parked Small Car (ABC-123) in Slot ID: #{id1}" # Show the result
  
  id2 = parking_lot.park_vehicle("XYZ-789", :small) # Park another small car
  puts "Parked Small Car (XYZ-789) in Slot ID: #{id2}" # Show the result
  
  id3 = parking_lot.park_vehicle("MED-456", :medium) # Park a medium car
  puts "Parked Medium Car (MED-456) in Slot ID: #{id3}" # Show the result
  
  id4 = parking_lot.park_vehicle("LRG-999", :large) # Park a large car
  puts "Parked Large Car (LRG-999) in Slot ID: #{id4}" # Show the result
  puts # Print a blank line
  
  puts "--- CURRENT STATUS ---" # Print a header for the status check
  parking_lot.status.each do |s| # For every slot in the status report...
    puts "Slot #{s[:slot_id]} (#{s[:size].to_s.capitalize}): #{s[:status]} | Vehicle: #{s[:vehicle]}" # Print its details
  end # End the each loop
  puts # Print a blank line
  
  puts "--- RELEASING SLOT #{id3} ---" # Header for freeing a slot
  parking_lot.release_slot(id3) # Release the medium car's slot
  puts "Slot ID #{id3} is now free." # Show the result
  puts # Print a blank line
  
  puts "--- FINAL STATUS ---" # Header for the final check
  parking_lot.status.each do |s| # Show every slot again...
     puts "Slot #{s[:slot_id]} (#{s[:size].to_s.capitalize}): #{s[:status]} | Vehicle: #{s[:vehicle]}" # Print details
  end # End the each loop
  
rescue ParkingLotError => e # If our system hits an expected error...
  puts "[ERROR]: #{e.message}" # Print the helpful error message
rescue StandardError => e # If something totally unexpected fails...
  puts "[UNEXPECTED ERROR]: #{e.message}" # Print the technical error message
end # End the error handling block
