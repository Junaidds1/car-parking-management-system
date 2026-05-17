# Car Parking Management System (CPMS)
**Milestone 3 - Dataflow Description**

### 1. Data Entry (Inputs)
Data enters the CPMS through two primary avenues:
* **Administrative Setup:** The system administrator initializes the core operational data. This includes adding user accounts to the `Users` table and defining the facility's physical layout by populating the `ParkingSlots` table. The admin also configures the pricing rules in the `FeeStructure` table.
* **Vehicle Arrival (Transactional):** When a vehicle arrives, an attendant inputs the vehicle's details (License Plate, Type, Owner Name) into the system. The system checks if the vehicle already exists in the `Vehicles` table; if not, a new record is created. 

### 2. Data Movement & Processing
The core flow of data revolves around the `ParkingRecords` transaction table:
* **Check-In:** The attendant queries the `ParkingSlots` table for a slot where `Status = 'available'`. The system assigns the slot, changing its status to `'occupied'`. A new entry is written to `ParkingRecords`, capturing the `VehicleID`, `SlotID`, `UserID` (the attendant processing the entry), the applicable `FeeID` (based on the slot type), and the `EntryTime`.
* **Check-Out:** When the vehicle leaves, the system logs the `ExitTime` in `ParkingRecords`. The system then dynamically processes the data: it calculates the `Duration` (ExitTime - EntryTime), pulls the `RatePerHour` from the linked `FeeStructure` table, and computes the total `Fee`. 

### 3. Data Exit (Outputs & Reporting)
Data leaves the system primarily through views, receipts, and analytical reports:
* **Operational Outputs:** The system updates the `PaymentStatus` in `ParkingRecords` to `'paid'` and frees up the physical space by resetting the `ParkingSlots` status to `'available'`. A fee receipt is generated for the vehicle owner.
* **Analytical Outputs:** Administrators query the `ParkingRecords` table—joining it with `Vehicles` and `FeeStructure`—to generate summarized reports. These outputs include daily revenue calculations, peak occupancy hour analysis, and historical logs of specific license plates.