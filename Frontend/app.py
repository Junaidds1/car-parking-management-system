from flask import Flask, render_template, request, redirect, url_for, session

import mysql.connector

app = Flask(__name__)
app.secret_key = 'super_secret_cyberpunk_key'

def get_db_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="admin",
        database="carparkingdb"
    )

def fix_slot_numbers():
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM parkingslots ORDER BY SlotID ASC")
        slots = cursor.fetchall()
        
        floors_map = {
            'Basement': 'B',
            'G': 'G',
            '1': 'F',
            '2': 'S'
        }
        
        counters = {}
        
        for slot in slots:
            floor = slot['Floor']
            prefix = floors_map.get(floor, 'X')
            
            if floor not in counters:
                counters[floor] = 1
            else:
                counters[floor] += 1
                
            new_slot_number = f"{prefix}-{counters[floor]:02d}"
            
            cursor.execute("UPDATE parkingslots SET SlotNumber=%s WHERE SlotID=%s", (new_slot_number, slot['SlotID']))
            
        conn.commit()
        cursor.close()
        conn.close()
    except Exception as e:
        print("Error fixing slot numbers:", e)

# Fix slot numbers on startup
fix_slot_numbers()

def dict_factory(cursor, row):
    d = {}
    for idx, col in enumerate(cursor.description):
        d[col[0]] = row[idx]
    return d

@app.route('/login', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        username = request.form.get('username')
        password = request.form.get('password')
        # Hardcoded credentials for CPMS Admin
        if username == 'admin' and password == 'admin':
            session['logged_in'] = True
            session['username'] = 'Junaid M.'
            return redirect(url_for('dashboard'))
        else:
            return render_template('login.html', error='Invalid credentials. Authorized personnel only.')
    return render_template('login.html')

@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('login'))

@app.route('/')
def dashboard():
    if not session.get('logged_in'):
        return redirect(url_for('login'))
    return render_template('index.html', username=session.get('username'))

@app.route('/api/dashboard')
def api_dashboard():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    
    cursor.execute("SELECT COUNT(*) as total FROM parkingslots;")
    total_slots = cursor.fetchone()['total']
    
    cursor.execute("SELECT COUNT(*) as occupied FROM parkingslots WHERE Status = 'occupied';")
    active_parkings = cursor.fetchone()['occupied']
    
    available_slots = total_slots - active_parkings
    
    cursor.execute("SELECT SUM(Fee) as total_revenue FROM parkingrecords WHERE PaymentStatus = 'paid';")
    revenue_res = cursor.fetchone()['total_revenue']
    total_revenue = float(revenue_res) if revenue_res else 0.0
    
    query = """
        SELECT r.RecordID, v.LicensePlate, s.SlotNumber, r.EntryTime, r.Duration, r.Fee, r.PaymentStatus 
        FROM parkingrecords r
        JOIN vehicles v ON r.VehicleID = v.VehicleID
        JOIN parkingslots s ON r.SlotID = s.SlotID
        ORDER BY r.EntryTime DESC LIMIT 10;
    """
    cursor.execute(query)
    recent_records = cursor.fetchall()
    
    cursor.close()
    conn.close()
    
    return {
        "total_slots": total_slots,
        "available_slots": available_slots,
        "active_parkings": active_parkings,
        "total_revenue": total_revenue,
        "recent_records": recent_records
    }

from flask import request, jsonify

# ================= SLOTS API =================

@app.route('/api/slots', methods=['GET'])
def get_slots():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM parkingslots ORDER BY SlotID DESC")
    slots = cursor.fetchall()
    cursor.close()
    conn.close()
    return jsonify(slots)

@app.route('/api/slots', methods=['POST'])
def create_slot():
    data = request.json
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute(
        "INSERT INTO parkingslots (SlotNumber, Type, Zone, Floor, Status) VALUES (%s, %s, %s, %s, %s)",
        (data['SlotNumber'], data['Type'], data['Zone'], data['Floor'], data['Status'])
    )
    conn.commit()
    cursor.close()
    conn.close()
    return jsonify({"success": True, "message": "Slot created"})

@app.route('/api/slots/<int:id>', methods=['PUT'])
def update_slot(id):
    data = request.json
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute(
        "UPDATE parkingslots SET SlotNumber=%s, Type=%s, Zone=%s, Floor=%s, Status=%s WHERE SlotID=%s",
        (data['SlotNumber'], data['Type'], data['Zone'], data['Floor'], data['Status'], id)
    )
    conn.commit()
    cursor.close()
    conn.close()
    return jsonify({"success": True, "message": "Slot updated"})

@app.route('/api/slots/<int:id>', methods=['DELETE'])
def delete_slot(id):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM parkingslots WHERE SlotID=%s", (id,))
    conn.commit()
    cursor.close()
    conn.close()
    return jsonify({"success": True, "message": "Slot deleted"})

# ================= VEHICLES API =================

@app.route('/api/vehicles', methods=['GET'])
def get_vehicles():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM vehicles ORDER BY VehicleID DESC")
    vehicles = cursor.fetchall()
    cursor.close()
    conn.close()
    return jsonify(vehicles)

@app.route('/api/vehicles', methods=['POST'])
def create_vehicle():
    data = request.json
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute(
        "INSERT INTO vehicles (LicensePlate, Type, OwnerName, Contact) VALUES (%s, %s, %s, %s)",
        (data['LicensePlate'], data['Type'], data['OwnerName'], data.get('Contact', ''))
    )
    conn.commit()
    cursor.close()
    conn.close()
    return jsonify({"success": True, "message": "Vehicle created"})

@app.route('/api/vehicles/<int:id>', methods=['PUT'])
def update_vehicle(id):
    data = request.json
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute(
        "UPDATE vehicles SET LicensePlate=%s, Type=%s, OwnerName=%s, Contact=%s WHERE VehicleID=%s",
        (data['LicensePlate'], data['Type'], data['OwnerName'], data.get('Contact', ''), id)
    )
    conn.commit()
    cursor.close()
    conn.close()
    return jsonify({"success": True, "message": "Vehicle updated"})

@app.route('/api/vehicles/<int:id>', methods=['DELETE'])
def delete_vehicle(id):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM vehicles WHERE VehicleID=%s", (id,))
    conn.commit()
    cursor.close()
    conn.close()
    return jsonify({"success": True, "message": "Vehicle deleted"})

# ================= RECORDS API =================

@app.route('/api/records', methods=['GET'])
def get_records():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    query = """
        SELECT r.*, v.LicensePlate, s.SlotNumber 
        FROM parkingrecords r
        LEFT JOIN vehicles v ON r.VehicleID = v.VehicleID
        LEFT JOIN parkingslots s ON r.SlotID = s.SlotID
        ORDER BY r.EntryTime DESC
    """
    cursor.execute(query)
    records = cursor.fetchall()
    cursor.close()
    conn.close()
    return jsonify(records)

@app.route('/api/records', methods=['POST'])
def create_record():
    data = request.json
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    
    # Try to find a valid UserID and FeeID if they exist, else default to 1.
    try:
        cursor.execute("SELECT UserID FROM users LIMIT 1")
        user = cursor.fetchone()
        user_id = user['UserID'] if user else 1
    except:
        user_id = 1
        
    try:
        cursor.execute("SELECT FeeID FROM feestructures LIMIT 1")
        fee = cursor.fetchone()
        fee_id = fee['FeeID'] if fee else 1
    except:
        fee_id = 1
    
    cursor.execute(
        "INSERT INTO parkingrecords (VehicleID, SlotID, UserID, FeeID, Duration, Fee, PaymentStatus) VALUES (%s, %s, %s, %s, %s, %s, %s)",
        (data['VehicleID'], data['SlotID'], user_id, fee_id, data.get('Duration', 0), data.get('Fee', 0), data.get('PaymentStatus', 'unpaid'))
    )
    conn.commit()
    cursor.close()
    conn.close()
    return jsonify({"success": True, "message": "Record created"})

@app.route('/api/records/<int:id>', methods=['PUT'])
def update_record(id):
    data = request.json
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute(
        "UPDATE parkingrecords SET VehicleID=%s, SlotID=%s, Duration=%s, Fee=%s, PaymentStatus=%s WHERE RecordID=%s",
        (data['VehicleID'], data['SlotID'], data.get('Duration', 0), data.get('Fee', 0), data.get('PaymentStatus', 'unpaid'), id)
    )
    conn.commit()
    cursor.close()
    conn.close()
    return jsonify({"success": True, "message": "Record updated"})

@app.route('/api/records/<int:id>', methods=['DELETE'])
def delete_record(id):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM parkingrecords WHERE RecordID=%s", (id,))
    conn.commit()
    cursor.close()
    conn.close()
    return jsonify({"success": True, "message": "Record deleted"})

if __name__ == '__main__':
    app.run(debug=True, port=8000)