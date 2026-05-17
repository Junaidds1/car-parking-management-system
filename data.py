import csv
import random
from datetime import datetime, timedelta
from faker import Faker

fake = Faker()

# 1. Generate FeeStructure.csv (Only 4 rows possible due to UNIQUE ENUM constraint)
fee_structure = [
    [1, 'standard', 50.00, 50.00],
    [2, 'VIP', 150.00, 100.00],
    [3, 'reserved', 100.00, 100.00],
    [4, 'disabled', 0.00, 0.00]
]
with open('FeeStructure.csv', 'w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow(['FeeID', 'SlotType', 'RatePerHour', 'MinCharge'])
    writer.writerows(fee_structure)

# 2. Generate Users.csv (1 Admin, 9 Attendants)
users = [[1, 'admin_junaid', '$2y$10$hashedstring123', 'Junaid Muhammad', 'admin']]
for i in range(2, 11):
    users.append([
        i, 
        fake.user_name(), 
        '$2y$10$hashedstring123', 
        fake.name(), 
        'attendant'
    ])
with open('Users.csv', 'w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow(['UserID', 'Username', 'PasswordHash', 'Name', 'Role'])
    writer.writerows(users)

# 3. Generate ParkingSlots.csv (50 rows)
slots = []
types = ['standard', 'VIP', 'reserved', 'disabled']
zones = ['Zone A', 'Zone B', 'Main Floor', 'Basement']
for i in range(1, 51):
    slots.append([
        i,
        f"{random.choice(['A', 'B', 'C', 'D'])}-{i:02d}",
        random.choice(types),
        random.choice(zones),
        random.choice(['G', '1', '2']),
        random.choice(['available', 'occupied'])
    ])
with open('ParkingSlots.csv', 'w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow(['SlotID', 'SlotNumber', 'Type', 'Zone', 'Floor', 'Status'])
    writer.writerows(slots)

# 4. Generate Vehicles.csv (50 rows)
vehicles = []
v_types = ['car', 'bike', 'van', 'truck']
# Includes localized realistic plates
prefixes = ['LEE', 'PSH', 'ISB', 'LHR', 'KHI'] 
for i in range(1, 51):
    vehicles.append([
        i,
        f"{random.choice(prefixes)}-{random.randint(10, 9999)}",
        random.choice(v_types),
        fake.name(),
        fake.phone_number()
    ])
with open('Vehicles.csv', 'w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow(['VehicleID', 'LicensePlate', 'Type', 'OwnerName', 'Contact'])
    writer.writerows(vehicles)

# 5. Generate ParkingRecords.csv (50 rows)
records = []
for i in range(1, 51):
    entry_time = fake.date_time_between(start_date='-30d', end_date='now')
    duration = round(random.uniform(0.5, 8.0), 2)
    exit_time = entry_time + timedelta(hours=duration)
    fee_id = random.randint(1, 4)
    rate = fee_structure[fee_id - 1][2]
    fee = round(duration * rate, 2)
    
    records.append([
        i,
        random.randint(1, 50), # VehicleID
        random.randint(1, 50), # SlotID
        random.randint(2, 10), # UserID (attendant)
        fee_id,
        entry_time.strftime('%Y-%m-%d %H:%M:%S'),
        exit_time.strftime('%Y-%m-%d %H:%M:%S'),
        duration,
        fee,
        random.choice(['paid', 'unpaid'])
    ])
with open('ParkingRecords.csv', 'w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow(['RecordID', 'VehicleID', 'SlotID', 'UserID', 'FeeID', 'EntryTime', 'ExitTime', 'Duration', 'Fee', 'PaymentStatus'])
    writer.writerows(records)

print("All 5 CSV files generated successfully!")