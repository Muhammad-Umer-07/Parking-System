class ParkingLotError < StandardError; end # Define a base error class for our parking lot system

class ParkingLotFullError < ParkingLotError; end # Error for when no compatible slots are available

class SlotNotFoundError < ParkingLotError; end # Error for when an invalid slot ID is provided

class SlotAlreadyEmptyError < ParkingLotError; end # Error for when trying to release an empty slot

class InvalidVehicleSizeError < ParkingLotError; end # Error for when an improper vehicle size is used
