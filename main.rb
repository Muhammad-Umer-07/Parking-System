# frozen_string_literal: true

require_relative('lib/parking_lot')

# Demonstration of the Parking Lot System CLI
begin
  puts('--- INITIALIZING PARKING LOT ---')
  config = { small: 3, medium: 2, large: 1 }
  parking_lot = ParkingLot.new(config)
  puts("Parking Lot initialized with: #{config.inspect}\n\n")

  puts('--- PARKING VEHICLES ---')
  id1 = parking_lot.park_vehicle('ABC-123', :small)
  puts("Parked Small Car (ABC-123) in Slot ID: #{id1}")

  id2 = parking_lot.park_vehicle('XYZ-789', :small)
  puts("Parked Small Car (XYZ-789) in Slot ID: #{id2}")

  id3 = parking_lot.park_vehicle('MED-456', :medium)
  puts("Parked Medium Car (MED-456) in Slot ID: #{id3}")

  id4 = parking_lot.park_vehicle('LRG-999', :large)
  puts("Parked Large Car (LRG-999) in Slot ID: #{id4}\n\n")

  puts('--- CURRENT STATUS ---')
  parking_lot.status.each do |s|
    puts("Slot #{s[:slot_id]} (#{s[:size].to_s.capitalize}): #{s[:status]} | Vehicle: #{s[:vehicle]}")
  end
  puts("\n")

  puts("--- RELEASING SLOT #{id3} ---")
  parking_lot.release_slot(id3)
  puts("Slot ID #{id3} is now free.\n\n")

  puts('--- FINAL STATUS ---')
  parking_lot.status.each do |s|
    puts("Slot #{s[:slot_id]} (#{s[:size].to_s.capitalize}): #{s[:status]} | Vehicle: #{s[:vehicle]}")
  end
rescue ParkingLot::Error => e
  puts("[ERROR]: #{e.message}")
rescue StandardError => e
  puts("[UNEXPECTED ERROR]: #{e.message}")
end
