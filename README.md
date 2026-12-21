# 🏢 Campus Hostel Management System (JavaFX 21 + MySQL)

A modern, high-performance desktop application built for university residential campus administration and student accommodation management. Designed for a B.Tech Computer Science end-semester capstone project, it demonstrates enterprise-grade software engineering best practices: **Layered Clean Architecture (MVC + DAO + Service)**, **ACID-compliant transactional operations**, **BCrypt password security**, **HikariCP connection pooling**, and a non-blocking, responsive **JavaFX 21** user interface with dynamic Light/Dark theme switching.

---

## 🚀 Key Features

### 👑 Administrator Portal
1. **Live Analytics Dashboard**:
   - Real-time KPI summary cards (Total Students, Total Rooms, Available Rooms, Occupancy, Total Fee Arrears, Active Complaints, Today's Attendance Rate).
   - 4 Interactive JavaFX Charts:
     - Room Occupancy Distribution (`PieChart`)
     - Monthly Fee Collections (`BarChart`)
     - Complaints by Category (`PieChart`)
     - 7-Day Attendance Trend (`LineChart`)
   - Non-blocking asynchronous query refresh via `javafx.concurrent.Task`.
2. **Student Directory & CRUD**:
   - Comprehensive student registry (Reg Number, Full Name, Department, Year, Gender, Phone, Email, Address, Guardian Contacts).
   - Live multi-field search and filters by Department, Year, and Gender.
   - Strict client-side validation (10-digit Indian phone numbers, RFC-compliant email, unique registration numbers).
   - Add/Edit modals and safe deletion with foreign key integrity checks.
3. **Room Inventory & Capacity Tracking**:
   - Multi-category room catalog (**Single**, **Double**, **Triple**, **Four sharing**).
   - Real-time bed occupancy calculations and color-coded status badges:
     - 🟢 **Available** (0 beds occupied)
     - 🟠 **Partially Occupied** (some beds filled)
     - 🔴 **Full** (capacity reached)
4. **Hostel Allocation Engine (ACID Transactions)**:
   - **Manual Allocation**: Assign unallocated students to available inventory.
   - **Auto-Allocation Algorithm**: Automatically matches unassigned students to available rooms by gender block preference (`Block A` for Boys, `Block B` for Girls).
   - **Guaranteed Invariants**: Strictly prevents double allocation and prevents allocating to full rooms using `SELECT ... FOR UPDATE` database row locks.
   - **Room Transfer & Vacate**: Transactional room changes and vacate workflows with audit note logging.
5. **Fee Management & Printable Receipts**:
   - Academic term billing ledger (Total Assessed, Paid, Pending Balance, Status: `Paid`, `Partially Paid`, `Pending`).
   - Transactional payment recording supporting UPI, Net Banking, Cards, Demand Draft, and Cash.
   - Official electronic receipt generator with direct printing via JavaFX `PrinterJob`.
6. **Night Attendance Roll Call**:
   - Daily resident curfew roll call with date picker.
   - Instant "Mark All Present" batch action and individual status updates (`Present`, `Absent`, `Leave`).
   - Real-time attendance rate calculation.
7. **Facility Complaints Management**:
   - Ticket classification across 7 categories (**Food**, **Electricity**, **Water**, **Wi-Fi**, **Room Maintenance**, **Cleaning**, **Other**).
   - Workflow statuses: `Submitted` ➔ `In Progress` ➔ `Resolved`.
   - Resolution remarks entry dialog.
   - Background daemon thread (`ScheduledExecutorService`) auto-polling every 15 seconds to notify administrators of newly filed student tickets.
8. **Campus Visitor Security Register**:
   - Visitor check-in logging (Visitor Name, Phone, Resident Visited, Room, Relation, Purpose, Entry Timestamp).
   - Active visitor tracking and one-click "Mark Exit" action with automatic departure timestamping.
9. **Notice Board & Announcements**:
   - Admin notice broadcast tool supporting target audience (`ALL`, `STUDENTS`, `STAFF`) and priority levels (`LOW`, `MEDIUM`, `HIGH`, `URGENT`).
   - One-click deletion of outdated bulletins.
10. **Reports & Analytics Center**:
    - 6 Comprehensive tabular reports: Student Directory, Room Occupancy, Fee Collections, Daily Attendance, Complaints Log, Visitor Register.
    - Pure Java CSV export engine (`ExportUtil`).
    - Direct document printing via JavaFX `PrinterJob`.
11. **System Settings & Theming**:
    - Real-time Light / Dark theme switching with persistent stylesheet management (`ThemeManager`).
    - Admin password modification with current password verification.

---

### 🎓 Student Residence Portal
1. **Student Dashboard**:
   - Personalized welcome banner showing academic credentials.
   - Summary cards for active room allocation, pending fee balance, attendance percentage, and active maintenance tickets.
   - Live campus notice board feed.
2. **Dedicated Room & Roommate View**:
   - Comprehensive room details (Block, Room Number, Room Category, Monthly Tariff, Bed Occupancy, Allocation Date, Term Notes).
   - **Roommates / Co-Residents Table**: Displays other active resident students sharing the same room (Name, Reg Number, Department, Year, Contact).
   - Clear indicators for Single Occupancy rooms or unallocated states.
3. **Student Profile**:
   - Read-only viewing of official academic credentials (Registration Number, Department, Academic Year, Gender, College Email).
   - Student self-service editing strictly restricted to contact details (Phone Number, Residential Address, Guardian Contact).
4. **Fees & Electronic Receipts**:
   - Personal payment history ledger with term breakdowns.
   - View and reprint official payment receipts anytime.
5. **Night Attendance History**:
   - Personal daily roll call register and compliance rate percentage with minimum 75% curfew adherence indicator.
6. **Maintenance Complaints**:
   - File new facility repair complaints with category selection, title, and detailed descriptions.
   - Track status updates (`Submitted` ➔ `In Progress` ➔ `Resolved`) and view admin resolution remarks.
7. **Campus Notice Board**:
   - Filtered view of notices directed to students and the general campus community.
8. **Security & Data Isolation**:
   - Enforced in the service and data layers: Students can only view and query their own records.
   - Students cannot access administrative controls or navigate to admin pages.

---

## 🛠️ Technology Stack

| Component | Technology | Version | Purpose |
|---|---|---|---|
| **Language** | Java | 17 (LTS) / 21 Target | Core Application Logic |
| **GUI Framework** | JavaFX | 21.0.2 | Controls, FXML, Charts, CSS Stylesheets |
| **Build System** | Apache Maven | 3.9+ | Dependency Management & Build Automation |
| **Database** | MySQL | 8.x | Normalized Relational Data Store |
| **Connection Pool** | HikariCP | 5.1.0 | Fast, Thread-Safe JDBC Connection Pool |
| **Security** | jBCrypt | 0.4 | Salted Blowfish Password Hashing |
| **Iconography** | Ikonli | 12.3.1 | FontAwesome 5 & Feather Vector Icons |
| **Testing** | JUnit 5 (Jupiter) | 5.10.2 | Unit Testing (`8/8 Passing`) |

---

## 🗄️ Database Setup & Installation

### Step 1: Start MySQL
Ensure your MySQL server (via XAMPP, MySQL Workbench, or Windows Service) is running on `localhost:3306`.

### Step 2: Configure Database Credentials
Open `src/main/resources/db.properties` (or `db.properties` at project root) and verify your MySQL username and password:
```properties
db.url=jdbc:mysql://localhost:3306/hostel_management?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
db.user=root
db.password=root
```
*(Modify `db.user` and `db.password` if your local MySQL root password differs).*

### Step 3: Run Database Migrations
Run `schema.sql` and `sample_data.sql` using MySQL CLI or your preferred GUI tool:
```bash
mysql -u root -p < schema.sql
mysql -u root -p < sample_data.sql
```
*(Alternatively, when launching the application, `DatabaseConnection.initializeDatabaseIfEmpty()` will automatically create the tables and seed data if the database is uninitialized!)*

---

## 🔑 Default Credentials

All passwords are encrypted with standard **BCrypt (Cost Factor 10)**.

| Role | Username / Identifier | Password | Access Level |
|---|---|---|---|
| **Administrator** | `admin` | `admin123` | Master Administrative Shell (All 11 modules) |
| **Student 1** | `rahul.sharma` *(or `REG2024001`)* | `student123` | Student Portal (Block A, Single Room A-101) |
| **Student 2** | `priya.patel` *(or `REG2024002`)* | `student123` | Student Portal (Block B, Single Room B-101) |
| **Student 3** | `amit.kumar` *(or `REG2024003`)* | `student123` | Student Portal (Block A, Double Room A-103) |
| **Student 4** | `sneha.reddy` *(or `REG2024004`)* | `student123` | Student Portal (Block B, Double Room B-103) |
| **Student 5** | `vikram.singh` *(or `REG2024005`)* | `student123` | Student Portal (Block A, Double Room A-103) |

*(Note: Students can sign in using either their username e.g. `rahul.sharma` or their Registration Number e.g. `REG2024001`).*

---

## 🏃 Running the Application

### Option A: Via Maven (Development Mode)
Run the following command from the project root:
```bash
mvn clean javafx:run
```

### Option B: Build & Run Standalone Executable Fat JAR
1. Package the standalone JAR:
   ```bash
   mvn clean package -DskipTests
   ```
2. Run the shaded JAR:
   ```bash
   java -jar target/hostel-management-system-1.0.0-executable.jar
   ```

---

## 🧪 Testing

Execute automated unit tests:
```bash
mvn test
```
All 8 automated tests verify database connection property parsing, HikariCP pool health, BCrypt authentication hashing, role enforcement, and secure password recovery.

---

## 📐 Architecture & Project Structure

```
com.hostel
├── Launcher.java                  # Standalone bootstrap launcher (avoids JavaFX module issues)
├── Main.java                      # JavaFX Entry Point & Navigation Coordinator
├── model                          # Plain Old Java Objects (POJOs) with strong typing
│   ├── User.java, Student.java, Room.java, RoomAllocation.java
│   ├── FeeRecord.java, Attendance.java, Complaint.java, Visitor.java, Announcement.java
├── dao                            # Data Access Object Interfaces & JDBC Implementations
│   ├── UserDao.java               / UserDaoImpl.java
│   ├── StudentDao.java            / StudentDaoImpl.java
│   ├── RoomDao.java               / RoomDaoImpl.java
│   ├── AllocationDao.java         / AllocationDaoImpl.java (ACID Row-Locking Transactions)
│   ├── FeeDao.java                / FeeDaoImpl.java (ACID Payment Ledger Transactions)
│   ├── AttendanceDao.java         / AttendanceDaoImpl.java
│   ├── ComplaintDao.java          / ComplaintDaoImpl.java
│   ├── VisitorDao.java            / VisitorDaoImpl.java
│   └── AnnouncementDao.java       / AnnouncementDaoImpl.java
├── service                        # Business Logic & Security
│   ├── AuthService.java           # BCrypt verify, role routing, password reset
│   └── DashboardService.java      # Live SQL KPI aggregations & Chart datasets
├── controller                     # JavaFX FXML Controllers
│   ├── LoginController.java
│   ├── AdminMainController.java   # Admin sidebar shell with dynamic view switcher
│   ├── DashboardController.java   # Live charts & metric cards
│   ├── StudentMgmtController.java # Student CRUD & modal dialogs
│   ├── RoomMgmtController.java    # Room inventory & status chips
│   ├── AllocationController.java  # Room allocation & auto-allocation
│   ├── FeeMgmtController.java     # Fees, payment processing & receipt printing
│   ├── AttendanceController.java  # Daily roll call & bulk marking
│   ├── ComplaintController.java   # Issue resolution & auto-refresh polling
│   ├── VisitorController.java     # Visitor check-in/out register
│   ├── AnnouncementController.java# Admin notice broadcast & deletion
│   ├── ReportsController.java     # CSV exports & print preview
│   ├── SettingsController.java    # Theme switching & password change
│   └── student                    # Dedicated Student Controllers
│       ├── StudentMainController.java
│       ├── StudentDashboardController.java
│       ├── StudentRoomController.java     # Room specs & roommates list
│       ├── StudentProfileController.java  # Restricted profile editing
│       ├── StudentFeeController.java      # Personal billing ledger & receipt reprint
│       ├── StudentAttendanceController.java
│       ├── StudentComplaintController.java# File ticket & track status
│       └── StudentAnnouncementController.java
├── database
│   └── DatabaseConnection.java    # HikariCP DataSource & auto-migration loader
└── util
    ├── PasswordUtil.java          # Salted BCrypt hashing & verification
    ├── SessionManager.java        # Thread-safe user session management
    ├── ThemeManager.java          # Runtime Light/Dark CSS switching
    ├── ValidationUtil.java        # Input sanitization & regex validators
    └── ExportUtil.java            # CSV tabular exporter
```

---

## 🎨 Theme Palette
The user interface follows modern design standards:
- **Navy Primary**: `#0B1F3A`
- **Royal Blue Accent**: `#2563EB`
- **Background Light**: `#F3F4F6`
- **Cards Light**: `#FFFFFF`
- **Background Dark**: `#0F172A`
- **Cards Dark**: `#1E293B`
- **Status Green (Success)**: `#16A34A`
- **Status Amber (Warning)**: `#F59E0B`
- **Status Red (Danger)**: `#DC2626`

---

## 📄 License & Credits
Developed as an academic capstone project in Computer Science & Engineering. Built using Java 17, JavaFX 21, and MySQL.
