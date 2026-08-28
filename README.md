# Parking Lot Management System (Ruby Intern Project)

Welcome to the Parking Lot Management System! This project was built to demonstrate clean Object-Oriented Programming (OOP) in Ruby, specifically tailored for a beginner or intern level understanding.

## Table of Contents
1. [How the Project Works](#how-the-project-works)
2. [Project Structure](#project-structure)
3. [The Flow of the Application](#the-flow-of-the-application)
4. [Logic and Connection](#logic-and-connection)
5. [How to Run the Project](#how-to-run-the-project)
6. [Using the Application Locally](#using-the-application-locally)

---

## How the Project Works
The system simulates a physical parking lot where vehicles (Small, Medium, or Large) arrive and are allocated a parking slot based on their size.

- **Small Vehicles**: Can park in any slot (Small, Medium, or Large).
- **Medium Vehicles**: Can park in Medium or Large slots.
- **Large Vehicles**: Can only park in Large slots.

**The Efficiency Rule**: The system always tries to find the SMALLEST compatible slot first. If there are multiple slots of the same size, it chooses the one with the lowest slot number (closest to the entrance).

---

## Project Structure
The project is organized into logical folders and files:

- `parking_lot_system/` (Root)
  - `app.rb`: The Sinatra web server.
  - `main.rb`: The CLI demo script.
  - `views/`: Contains the web templates.
    - `index.erb`: The beautiful dark-mode UI.
  - `lib/`: Contains the core logic.
    - `vehicle.rb`, `parking_slot.rb`, `parking_lot.rb`, `errors.rb`.
  - `spec/`: Contains the automated tests (RSpec).
    - `vehicle_spec.rb`: Tests specifically for the Vehicle class.
    - `parking_slot_spec.rb`: Tests specifically for the ParkingSlot class.
    - `parking_lot_spec.rb`: Tests for the overall manager and efficiency rules.

---

## The Flow of the Application
1. **Initialization**: We create a `ParkingLot` object and tell it how many slots of each size we want.
2. **Parking**: When a vehicle arrives, we call `park_vehicle`. The system:
   - Creates a `Vehicle` object.
   - Filters all free slots that are compatible with the vehicle size.
   - Sorts them by size and then by ID to find the most efficient spot.
   - Parks the vehicle and returns the Slot ID.
3. **Releasing**: We can free up a slot by providing its ID.
4. **Status**: We can ask the system for a report of all slots and who is parked where.

---

## Logic and Connection
- **Vehicle & Slot**: A `ParkingSlot` has a variable `@parked_vehicle`. When a vehicle is parked, we "assign" the `Vehicle` object to that slot.
- **Errors**: We use custom exceptions like `ParkingLotFullError`. If the system can't find a spot, it "raises" this error, which can be "caught" and handled gracefully.
- **Encapsulation**: Each class manages its own data. For example, only the `ParkingSlot` knows if it's free or not.

---

## How to Run the Project

### Prerequisites
- Ruby 3.0 or higher installed.
- (Optional but recommended) RSpec gem for running tests.


### Step-by-Step Instructions

1. **Install Dependencies**:
   ```bash
   bundle install
   ```

2. **Run the Web Application**:
   ```bash
   bundle exec ruby app.rb
   ```
   Visit [http://localhost:4567](http://localhost:4567).

3. **Run the Tests & Check Coverage**:
   ```bash
   bundle exec rspec
   ```
   After running, open `coverage/index.html` to see the 100% coverage report.

4. **Run the CLI Demo**:
   ```bash
   bundle exec ruby main.rb
   ```

---

## Using the Application Locally

### Web Application

Start the server and open [http://localhost:4567](http://localhost:4567) in your browser:

```bash
bundle exec ruby app.rb
```

From the web interface, you can:

- **View parking lot status**: Each slot displays its number, supported size, availability, and the parked vehicle's license plate when occupied.
- **Park a vehicle**: Enter a license plate, select the vehicle size, and click **Park Vehicle**. The application assigns the smallest compatible available slot.
- **Release an occupied slot**: Click **Release** on an occupied slot card.
- **Release a slot manually**: Enter a slot number in the **Manual Release** form and click **Release Slot**.
- **View feedback**: A success or error message is displayed after each parking or release request.

The parking lot starts with three small slots, two medium slots, and one large slot. Its data is stored in memory, so stopping or restarting the server resets all slots to their initial free state. Stop the server with `Ctrl+C`.

### CLI Demonstration

Run the example workflow from a terminal:

```bash
bundle exec ruby main.rb
```

The script initializes a parking lot, parks several vehicles, prints the current status, releases one slot, and prints the updated status. It is a demonstration script rather than an interactive prompt; change the example calls in `main.rb` to try different vehicle sizes, license plates, or slot configurations.
