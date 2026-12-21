-- =============================================================================
-- HOSTEL MANAGEMENT SYSTEM - DATABASE SCHEMA
-- Target Engine: MySQL 8.x / MariaDB
-- Character Set: utf8mb4, Collation: utf8mb4_unicode_ci
-- =============================================================================

CREATE DATABASE IF NOT EXISTS hostel_management
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE hostel_management;

-- -----------------------------------------------------------------------------
-- 1. USERS TABLE (Authentication & Role-Based Access Control)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('ADMIN', 'STUDENT') NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    status ENUM('ACTIVE', 'INACTIVE') NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_users_username (username),
    INDEX idx_users_email (email),
    INDEX idx_users_role (role)
) ENGINE=InnoDB;

-- -----------------------------------------------------------------------------
-- 2. STUDENTS TABLE (Demographics, Academic Info, Guardian Details)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NULL UNIQUE,
    reg_number VARCHAR(30) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    department VARCHAR(50) NOT NULL,
    academic_year INT NOT NULL CHECK (academic_year >= 1 AND academic_year <= 5),
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    address TEXT NULL,
    guardian_name VARCHAR(100) NULL,
    guardian_phone VARCHAR(15) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_students_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_students_reg (reg_number),
    INDEX idx_students_dept (department),
    INDEX idx_students_year (academic_year),
    INDEX idx_students_gender (gender)
) ENGINE=InnoDB;

-- -----------------------------------------------------------------------------
-- 3. ROOMS TABLE (Inventory, Capacity & Occupancy Tracking)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(20) NOT NULL UNIQUE,
    block_name VARCHAR(30) NOT NULL,
    room_type ENUM('Single', 'Double', 'Triple', 'Four sharing') NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    occupied_beds INT NOT NULL DEFAULT 0 CHECK (occupied_beds >= 0 AND occupied_beds <= capacity),
    monthly_fee DECIMAL(10,2) NOT NULL CHECK (monthly_fee >= 0),
    status ENUM('Available', 'Partially Occupied', 'Full', 'Maintenance') NOT NULL DEFAULT 'Available',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_rooms_number (room_number),
    INDEX idx_rooms_block (block_name),
    INDEX idx_rooms_type (room_type),
    INDEX idx_rooms_status (status)
) ENGINE=InnoDB;

-- -----------------------------------------------------------------------------
-- 4. ROOM ALLOCATIONS TABLE (Hostel Occupancy & Transfer History)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS room_allocations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    room_id INT NOT NULL,
    allocated_date DATE NOT NULL,
    vacated_date DATE NULL,
    status ENUM('ACTIVE', 'VACATED', 'TRANSFERRED') NOT NULL DEFAULT 'ACTIVE',
    notes TEXT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_alloc_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    CONSTRAINT fk_alloc_room FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE RESTRICT,
    INDEX idx_alloc_student (student_id),
    INDEX idx_alloc_room (room_id),
    INDEX idx_alloc_status (status)
) ENGINE=InnoDB;

-- -----------------------------------------------------------------------------
-- 5. FEE RECORDS TABLE (Ledger, Payments, Receipt Tracking)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS fee_records (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    academic_term VARCHAR(50) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    paid_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00 CHECK (paid_amount >= 0),
    pending_amount DECIMAL(10,2) NOT NULL CHECK (pending_amount >= 0),
    status ENUM('Paid', 'Partially Paid', 'Pending') NOT NULL DEFAULT 'Pending',
    payment_date DATETIME NULL,
    payment_method VARCHAR(30) NULL,
    receipt_number VARCHAR(60) NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_fee_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    INDEX idx_fee_student (student_id),
    INDEX idx_fee_status (status),
    INDEX idx_fee_term (academic_term)
) ENGINE=InnoDB;

-- -----------------------------------------------------------------------------
-- 6. ATTENDANCE TABLE (Daily Student Night Attendance Register)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Leave') NOT NULL DEFAULT 'Present',
    remarks VARCHAR(255) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_att_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    UNIQUE KEY uq_student_attendance_date (student_id, attendance_date),
    INDEX idx_att_date (attendance_date),
    INDEX idx_att_status (status)
) ENGINE=InnoDB;

-- -----------------------------------------------------------------------------
-- 7. COMPLAINTS TABLE (Issue Ticketing & Resolution Lifecycle)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS complaints (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    category ENUM('Food', 'Electricity', 'Water', 'Wi-Fi', 'Room Maintenance', 'Cleaning', 'Other') NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    status ENUM('Submitted', 'In Progress', 'Resolved') NOT NULL DEFAULT 'Submitted',
    resolution_remarks TEXT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP NULL,
    CONSTRAINT fk_complaint_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    INDEX idx_complaint_student (student_id),
    INDEX idx_complaint_category (category),
    INDEX idx_complaint_status (status)
) ENGINE=InnoDB;

-- -----------------------------------------------------------------------------
-- 8. VISITORS TABLE (Campus Entry/Exit Security Register)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS visitors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    visitor_name VARCHAR(100) NOT NULL,
    visitor_phone VARCHAR(15) NOT NULL,
    student_id INT NOT NULL,
    relation VARCHAR(50) NOT NULL,
    purpose VARCHAR(255) NOT NULL,
    entry_time DATETIME NOT NULL,
    exit_time DATETIME NULL,
    status ENUM('Active', 'Exited') NOT NULL DEFAULT 'Active',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_visitor_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    INDEX idx_visitor_student (student_id),
    INDEX idx_visitor_status (status),
    INDEX idx_visitor_entry (entry_time)
) ENGINE=InnoDB;

-- -----------------------------------------------------------------------------
-- 9. ANNOUNCEMENTS TABLE (Broadcast Notice Board)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS announcements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    target_audience ENUM('ALL', 'STUDENTS', 'STAFF') NOT NULL DEFAULT 'ALL',
    priority ENUM('LOW', 'MEDIUM', 'HIGH', 'URGENT') NOT NULL DEFAULT 'MEDIUM',
    created_by INT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_announcement_user FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_announcement_priority (priority),
    INDEX idx_announcement_audience (target_audience)
) ENGINE=InnoDB;
