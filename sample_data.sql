-- =============================================================================
-- HOSTEL MANAGEMENT SYSTEM - SAMPLE DATA
-- Password for admin: admin123
-- Password for all students: student123
-- BCrypt Hashing: Cost Factor 10
-- admin123 hash:    $2a$10$seWqPJCHEBhCwFnrGL9J6.leJ1uwa7qIozEeVj4vkJLXX8O5rh7Ea
-- student123 hash:  $2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W
-- =============================================================================

USE hostel_management;

-- -----------------------------------------------------------------------------
-- 1. SEED USERS (1 Admin + 12 Students)
-- -----------------------------------------------------------------------------
INSERT INTO users (id, username, password_hash, role, email, status) VALUES
(1,  'admin',         '$2a$10$seWqPJCHEBhCwFnrGL9J6.leJ1uwa7qIozEeVj4vkJLXX8O5rh7Ea', 'ADMIN',   'admin@hostel.edu',       'ACTIVE'),
(2,  'rahul.sharma',  '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'rahul.sharma@hostel.edu',  'ACTIVE'),
(3,  'priya.patel',   '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'priya.patel@hostel.edu',   'ACTIVE'),
(4,  'amit.kumar',    '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'amit.kumar@hostel.edu',    'ACTIVE'),
(5,  'sneha.reddy',   '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'sneha.reddy@hostel.edu',   'ACTIVE'),
(6,  'vikram.singh',  '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'vikram.singh@hostel.edu',  'ACTIVE'),
(7,  'ananya.das',    '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'ananya.das@hostel.edu',    'ACTIVE'),
(8,  'rohit.verma',   '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'rohit.verma@hostel.edu',   'ACTIVE'),
(9,  'pooja.nair',    '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'pooja.nair@hostel.edu',    'ACTIVE'),
(10, 'karan.mehta',   '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'karan.mehta@hostel.edu',   'ACTIVE'),
(11, 'divya.joshi',   '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'divya.joshi@hostel.edu',   'ACTIVE'),
(12, 'arjun.iyer',    '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'arjun.iyer@hostel.edu',    'ACTIVE'),
(13, 'neha.gupta',    '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'neha.gupta@hostel.edu',    'ACTIVE'),
(14, 'roshan',        '$2a$10$adUilZDEmFjOfgvQToLlvuu7VC/GY5ARGW5rjSPYc6ejzZ8fZWK.W', 'STUDENT', 'roshan@hostel.edu',        'ACTIVE')
ON DUPLICATE KEY UPDATE status = VALUES(status);

-- -----------------------------------------------------------------------------
-- 2. SEED STUDENTS (12 Students across CSE, ECE, ME, Civil, IT)
-- -----------------------------------------------------------------------------
INSERT INTO students (id, user_id, reg_number, full_name, email, phone, department, academic_year, gender, address, guardian_name, guardian_phone) VALUES
(1,  2,  'REG2024001', 'Rahul Sharma',  'rahul.sharma@hostel.edu',  '9876543210', 'Computer Science', 3, 'Male',   '12 MG Road, Bangalore', 'Suresh Sharma', '9876500001'),
(2,  3,  'REG2024002', 'Priya Patel',   'priya.patel@hostel.edu',   '9876543211', 'Computer Science', 2, 'Female', '45 Ring Road, Ahmedabad', 'Ramesh Patel', '9876500002'),
(3,  4,  'REG2024003', 'Amit Kumar',    'amit.kumar@hostel.edu',    '9876543212', 'Electronics & Comm', 4, 'Male',   '88 Park Street, Kolkata', 'Brijesh Kumar', '9876500003'),
(4,  5,  'REG2024004', 'Sneha Reddy',   'sneha.reddy@hostel.edu',   '9876543213', 'Information Tech', 1, 'Female', '19 Jubilee Hills, Hyderabad', 'Prabhakar Reddy', '9876500004'),
(5,  6,  'REG2024005', 'Vikram Singh',  'vikram.singh@hostel.edu',  '9876543214', 'Mechanical Engg', 3, 'Male',   '71 Civil Lines, Jaipur', 'Rajendra Singh', '9876500005'),
(6,  7,  'REG2024006', 'Ananya Das',    'ananya.das@hostel.edu',    '9876543215', 'Computer Science', 2, 'Female', '23 Salt Lake, Kolkata', 'Debashis Das', '9876500006'),
(7,  8,  'REG2024007', 'Rohit Verma',   'rohit.verma@hostel.edu',   '9876543216', 'Civil Engg', 4, 'Male',   '56 Gomti Nagar, Lucknow', 'Sunil Verma', '9876500007'),
(8,  9,  'REG2024008', 'Pooja Nair',    'pooja.nair@hostel.edu',    '9876543217', 'Electronics & Comm', 3, 'Female', '34 Marine Drive, Kochi', 'Mohan Nair', '9876500008'),
(9,  10, 'REG2024009', 'Karan Mehta',   'karan.mehta@hostel.edu',   '9876543218', 'Information Tech', 1, 'Male',   '90 Linking Road, Mumbai', 'Ashok Mehta', '9876500009'),
(10, 11, 'REG2024010', 'Divya Joshi',   'divya.joshi@hostel.edu',   '9876543219', 'Computer Science', 2, 'Female', '14 FC Road, Pune', 'Pramod Joshi', '9876500010'),
(11, 12, 'REG2024011', 'Arjun Iyer',    'arjun.iyer@hostel.edu',    '9876543220', 'Mechanical Engg', 3, 'Male',   '67 Anna Salai, Chennai', 'Venkatesh Iyer', '9876500011'),
(12, 13, 'REG2024012', 'Neha Gupta',    'neha.gupta@hostel.edu',    '9876543221', 'Civil Engg', 1, 'Female', '82 Mall Road, Shimla', 'Naresh Gupta', '9876500012'),
(13, 14, 'AP25110070111', 'Roshan',     'roshan@hostel.edu',        '9876543200', 'Computer Science', 3, 'Male',   'Campus Hostel, Bangalore', 'Guardian', '9876500000')
ON DUPLICATE KEY UPDATE full_name = VALUES(full_name);

-- -----------------------------------------------------------------------------
-- 3. SEED ROOMS (16 Rooms across Block A & Block B, all 4 Room Types)
-- -----------------------------------------------------------------------------
INSERT INTO rooms (id, room_number, block_name, room_type, capacity, occupied_beds, monthly_fee, status) VALUES
(1,  'A-101', 'Block A (Boys)',  'Single',       1, 1, 8000.00, 'Full'),
(2,  'A-102', 'Block A (Boys)',  'Single',       1, 0, 8000.00, 'Available'),
(3,  'A-103', 'Block A (Boys)',  'Double',       2, 2, 5500.00, 'Full'),
(4,  'A-104', 'Block A (Boys)',  'Double',       2, 1, 5500.00, 'Partially Occupied'),
(5,  'A-105', 'Block A (Boys)',  'Triple',       3, 2, 4200.00, 'Partially Occupied'),
(6,  'A-106', 'Block A (Boys)',  'Triple',       3, 0, 4200.00, 'Available'),
(7,  'A-107', 'Block A (Boys)',  'Four sharing', 4, 0, 3200.00, 'Available'),
(8,  'A-108', 'Block A (Boys)',  'Four sharing', 4, 0, 3200.00, 'Available'),
(9,  'B-101', 'Block B (Girls)', 'Single',       1, 1, 8000.00, 'Full'),
(10, 'B-102', 'Block B (Girls)', 'Single',       1, 0, 8000.00, 'Available'),
(11, 'B-103', 'Block B (Girls)', 'Double',       2, 2, 5500.00, 'Full'),
(12, 'B-104', 'Block B (Girls)', 'Double',       2, 1, 5500.00, 'Partially Occupied'),
(13, 'B-105', 'Block B (Girls)', 'Triple',       3, 2, 4200.00, 'Partially Occupied'),
(14, 'B-106', 'Block B (Girls)', 'Triple',       3, 0, 4200.00, 'Available'),
(15, 'B-107', 'Block B (Girls)', 'Four sharing', 4, 0, 3200.00, 'Available'),
(16, 'B-108', 'Block B (Girls)', 'Four sharing', 4, 0, 3200.00, 'Available')
ON DUPLICATE KEY UPDATE status = VALUES(status);

-- -----------------------------------------------------------------------------
-- 4. SEED ROOM ALLOCATIONS (Active Allocations + History)
-- -----------------------------------------------------------------------------
INSERT INTO room_allocations (id, student_id, room_id, allocated_date, vacated_date, status, notes) VALUES
-- Boys Allocations:
(1,  1,  1,  '2024-07-01', NULL,         'ACTIVE',      'Assigned Single Room A-101 on merit'),
(2,  3,  3,  '2024-07-01', NULL,         'ACTIVE',      'Assigned Double Room A-103 Bed 1'),
(3,  5,  3,  '2024-07-01', NULL,         'ACTIVE',      'Assigned Double Room A-103 Bed 2'),
(4,  7,  4,  '2024-07-01', NULL,         'ACTIVE',      'Assigned Double Room A-104 Bed 1'),
(5,  9,  5,  '2024-07-05', NULL,         'ACTIVE',      'Assigned Triple Room A-105 Bed 1'),
(6,  11, 5,  '2024-07-05', NULL,         'ACTIVE',      'Assigned Triple Room A-105 Bed 2'),
-- Girls Allocations:
(7,  2,  9,  '2024-07-01', NULL,         'ACTIVE',      'Assigned Single Room B-101 on request'),
(8,  4,  11, '2024-07-01', NULL,         'ACTIVE',      'Assigned Double Room B-103 Bed 1'),
(9,  6,  11, '2024-07-01', NULL,         'ACTIVE',      'Assigned Double Room B-103 Bed 2'),
(10, 8,  12, '2024-07-01', NULL,         'ACTIVE',      'Assigned Double Room B-104 Bed 1'),
(11, 10, 13, '2024-07-05', NULL,         'ACTIVE',      'Assigned Triple Room B-105 Bed 1'),
(12, 12, 13, '2024-07-05', NULL,         'ACTIVE',      'Assigned Triple Room B-105 Bed 2'),
-- Historical Vacated Allocation:
(13, 1,  6,  '2023-08-01', '2024-05-30', 'VACATED',     'Completed 2nd Year in Triple Room A-106')
ON DUPLICATE KEY UPDATE status = VALUES(status);

-- -----------------------------------------------------------------------------
-- 5. SEED FEE RECORDS (Term Billing, Real Payments & Balances)
-- -----------------------------------------------------------------------------
INSERT INTO fee_records (id, student_id, academic_term, total_amount, paid_amount, pending_amount, status, payment_date, payment_method, receipt_number) VALUES
(1,  1,  'Fall 2024', 48000.00, 48000.00, 0.00,     'Paid',           '2024-07-10 11:30:00', 'Bank Transfer', 'REC-2024-001'),
(2,  2,  'Fall 2024', 48000.00, 48000.00, 0.00,     'Paid',           '2024-07-11 14:15:00', 'Credit Card',   'REC-2024-002'),
(3,  3,  'Fall 2024', 33000.00, 33000.00, 0.00,     'Paid',           '2024-07-12 09:45:00', 'UPI',           'REC-2024-003'),
(4,  4,  'Fall 2024', 33000.00, 20000.00, 13000.00, 'Partially Paid', '2024-07-15 16:20:00', 'UPI',           'REC-2024-004'),
(5,  5,  'Fall 2024', 33000.00, 15000.00, 18000.00, 'Partially Paid', '2024-07-18 10:00:00', 'Net Banking',   'REC-2024-005'),
(6,  6,  'Fall 2024', 33000.00, 33000.00, 0.00,     'Paid',           '2024-07-19 12:10:00', 'Demand Draft',  'REC-2024-006'),
(7,  7,  'Fall 2024', 33000.00, 0.00,     33000.00, 'Pending',        NULL,                  NULL,            NULL),
(8,  8,  'Fall 2024', 33000.00, 33000.00, 0.00,     'Paid',           '2024-07-20 15:30:00', 'Credit Card',   'REC-2024-007'),
(9,  9,  'Fall 2024', 25200.00, 0.00,     25200.00, 'Pending',        NULL,                  NULL,            NULL),
(10, 10, 'Fall 2024', 25200.00, 15000.00, 10200.00, 'Partially Paid', '2024-07-22 13:40:00', 'UPI',           'REC-2024-008'),
(11, 11, 'Fall 2024', 25200.00, 25200.00, 0.00,     'Paid',           '2024-07-25 17:00:00', 'Bank Transfer', 'REC-2024-009'),
(12, 12, 'Fall 2024', 25200.00, 0.00,     25200.00, 'Pending',        NULL,                  NULL,            NULL)
ON DUPLICATE KEY UPDATE status = VALUES(status);

-- -----------------------------------------------------------------------------
-- 6. SEED ATTENDANCE (Recent 3 Days)
-- -----------------------------------------------------------------------------
INSERT INTO attendance (student_id, attendance_date, status, remarks) VALUES
(1,  CURDATE(), 'Present', 'Attended roll call'),
(2,  CURDATE(), 'Present', 'Attended roll call'),
(3,  CURDATE(), 'Present', 'Attended roll call'),
(4,  CURDATE(), 'Absent',  'Informed ill'),
(5,  CURDATE(), 'Present', 'Attended roll call'),
(6,  CURDATE(), 'Present', 'Attended roll call'),
(7,  CURDATE(), 'Leave',   'Authorized weekend pass'),
(8,  CURDATE(), 'Present', 'Attended roll call'),
(9,  CURDATE(), 'Present', 'Attended roll call'),
(10, CURDATE(), 'Present', 'Attended roll call'),
(11, CURDATE(), 'Absent',  'Unexcused absence'),
(12, CURDATE(), 'Present', 'Attended roll call')
ON DUPLICATE KEY UPDATE status = VALUES(status);

-- -----------------------------------------------------------------------------
-- 7. SEED COMPLAINTS (Various Categories & Statuses)
-- -----------------------------------------------------------------------------
INSERT INTO complaints (id, student_id, category, title, description, status, resolution_remarks, created_at, resolved_at) VALUES
(1, 1, 'Wi-Fi',             'Slow Internet speed in A-Block',    'Wi-Fi signal drops frequently on the 1st floor of Block A.', 'Resolved',    'Access point router rebooted and upgraded firmware.', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 4 DAY)),
(2, 4, 'Electricity',       'Study lamp switch loose',           'The table lamp socket in room B-103 sparks occasionally.',   'In Progress', 'Electrician scheduled for afternoon maintenance.', DATE_SUB(NOW(), INTERVAL 2 DAY), NULL),
(3, 7, 'Water',             'Low water pressure in 2nd floor',   'Water pressure in bathroom is very low in the morning.',      'Submitted',   NULL, DATE_SUB(NOW(), INTERVAL 1 DAY), NULL),
(4, 2, 'Food',              'Dinner menu timing conflict',       'Dinner service closes before the library study hour ends.',  'Resolved',    'Mess committee extended dinner serving by 30 minutes.', DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_SUB(NOW(), INTERVAL 6 DAY)),
(5, 5, 'Room Maintenance',  'Window latch broken',               'Window latch in A-103 does not close securely.',              'In Progress', 'Carpenter assigned work order #402.', NOW(), NULL),
(6, 8, 'Cleaning',          'Corridor cleaning needed',          'Block B 1st floor corridor requires deep cleaning.',          'Submitted',   NULL, NOW(), NULL)
ON DUPLICATE KEY UPDATE status = VALUES(status);

-- -----------------------------------------------------------------------------
-- 8. SEED VISITORS (Active & Historical)
-- -----------------------------------------------------------------------------
INSERT INTO visitors (id, visitor_name, visitor_phone, student_id, relation, purpose, entry_time, exit_time, status) VALUES
(1, 'Suresh Sharma',    '9876500001', 1, 'Father',  'Delivering textbooks and personal baggage', DATE_SUB(NOW(), INTERVAL 3 HOUR), DATE_SUB(NOW(), INTERVAL 1 HOUR), 'Exited'),
(2, 'Prabhakar Reddy', '9876500004', 4, 'Father',  'Academic discussion with hostel warden',    DATE_SUB(NOW(), INTERVAL 45 MINUTE), NULL,                                 'Active'),
(3, 'Ramesh Patel',     '9876500002', 2, 'Father',  'Medical assistance and medicine delivery',  DATE_SUB(NOW(), INTERVAL 2 HOUR),   NULL,                                 'Active')
ON DUPLICATE KEY UPDATE status = VALUES(status);

-- -----------------------------------------------------------------------------
-- 9. SEED ANNOUNCEMENTS (Notice Board)
-- -----------------------------------------------------------------------------
INSERT INTO announcements (id, title, content, target_audience, priority, created_by) VALUES
(1, 'Fire Safety Drill Scheduled',    'Mandatory fire evacuation drill will be conducted this Saturday at 10:00 AM for all blocks.',      'ALL',      'HIGH',   1),
(2, 'Hostel Mess Fee Deadline',       'Students with pending mess and hostel fees for Fall 2024 must clear arrears before month end.',      'STUDENTS', 'URGENT', 1),
(3, 'High-Speed Wi-Fi Upgrade',       'New optical fiber routers installed across Block A and Block B. New SSID: CampusHostel_5G.',        'ALL',      'MEDIUM', 1),
(4, 'Night Curfew Timing Reminder',   'All resident students must report for biometric/roll call by 09:30 PM sharp without exception.',    'STUDENTS', 'HIGH',   1)
ON DUPLICATE KEY UPDATE title = VALUES(title);
