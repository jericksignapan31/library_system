-- Sample student/user accounts for Portal login
-- Import this in phpMyAdmin for ustp_db database
-- Login credentials: Email and Password (which is the Birthdate)

INSERT INTO
    `users_tbl` (
        `Student_ID`,
        `Fname`,
        `Lname`,
        `MI`,
        `Address`,
        `Email`,
        `Password`,
        `Contact_Number`,
        `Year`,
        `Course`,
        `Section`,
        `Birthdate`,
        `profile`
    )
VALUES (
        '2021-001234',
        'Juan',
        'Dela Cruz',
        'P',
        'Purok 1, Barangay Poblacion, Cagayan de Oro, Misamis Oriental, Region X',
        'juan.delacruz@ustp.edu.ph',
        '2000-01-15',
        '09123456789',
        '3rd Year',
        'BSIT',
        'A',
        '2000-01-15',
        'default.jpg'
    ),
    (
        '2021-005678',
        'Maria',
        'Santos',
        'A',
        'Purok 5, Barangay Carmen, Cagayan de Oro, Misamis Oriental, Region X',
        'maria.santos@ustp.edu.ph',
        '2001-05-20',
        '09234567890',
        '2nd Year',
        'BSCS',
        'B',
        '2001-05-20',
        'default.jpg'
    ),
    (
        '2020-009012',
        'Pedro',
        'Reyes',
        'B',
        'Purok 3, Barangay Gusa, Cagayan de Oro, Misamis Oriental, Region X',
        'pedro.reyes@ustp.edu.ph',
        '1999-12-10',
        '09345678901',
        '4th Year',
        'BSIT',
        'C',
        '1999-12-10',
        'default.jpg'
    );