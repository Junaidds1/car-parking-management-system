# Car Parking Management System (CPMS) - Premium Dashboard

## Overview
The Car Parking Management System (CPMS) is a modern, full-stack web application designed to help administrators manage a parking facility efficiently. It features a premium, glassmorphic dark-mode dashboard that provides real-time insights, interactive maps, and complete database control.

## Key Features

1. **Live Dashboard & Analytics**
   - Real-time digital clock and capacity overviews.
   - Live calculations of Total Slots, Available Slots, Active Parkings, and Total Revenue.
   - A dynamic **Chart.js** Donut Chart visualizing current parking capacity.
   - A Live Parking Activity feed displaying the most recent transactions.

2. **Interactive Visual Parking Map**
   - A grid-based layout visually representing the physical parking space.
   - Color-coded slots (Green for available, Red for occupied).
   - Clickable slots that instantly open an editing modal.

3. **Complete CRUD Functionality (Create, Read, Update, Delete)**
   - **Parking Slots Management:** Add new slots, define types (VIP, Standard, Disabled), set zones, and change statuses.
   - **Vehicle Directory:** Register vehicles, link license plates, owner names, and contact details.
   - **Transaction Records:** Track entry times, durations, fees charged, and payment statuses (Paid/Unpaid).

4. **Modern UI/UX Enhancements**
   - **Instant Search:** Every data table includes a real-time search filter to quickly find license plates, record IDs, or slot numbers without reloading the page.
   - **SweetAlert2 Notifications:** Professional, animated confirmation dialogs for deleting records, preventing accidental data loss.
   - **Slide-in Toasts:** Non-intrusive success messages that pop up smoothly in the corner when saving data.
   - **Single Page Application (SPA) Feel:** Smooth tab navigation using JavaScript fetch APIs to ensure lightning-fast interactions without page reloads.

## Technology Stack
- **Backend:** Python (Flask), MySQL Connector
- **Database:** MySQL (`carparkingdb`)
- **Frontend:** HTML5, Custom CSS3 (Glassmorphism design), Vanilla JavaScript
- **Libraries/Frameworks:** Bootstrap 5.3, FontAwesome 6.4, Chart.js, SweetAlert2

## How to Run
1. Ensure your local MySQL server is running and contains the `carparkingdb` database.
2. Run the Flask backend server:
   ```bash
   python app.py
   ```
3. Open your web browser and navigate to `http://127.0.0.1:8000/`.
