-- Sample insert statements for users_tbl
-- Make sure the Password column exists before running this!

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
        `Birthdate`
    )
VALUES (
        '2022-0001',
        'Ana',
        'Lopez',
        'M',
        'Purok 2, Barangay 1, CDO, Misamis Oriental, Region X',
        'ana.lopez@ustp.edu.ph',
        '2002-03-10',
        '09111111111',
        '1st Year',
        'BSIT',
        'A',
        '2002-03-10'
    ),
    (
        '2022-0002',
        'Mark',
        'Rivera',
        'J',
        'Purok 4, Barangay 2, CDO, Misamis Oriental, Region X',
        'mark.rivera@ustp.edu.ph',
        '2001-07-22',
        '09222222222',
        '2nd Year',
        'BSCS',
        'B',
        '2001-07-22'
    ),
    (
        '2022-0003',
        'Liza',
        'Torres',
        'S',
        'Purok 6, Barangay 3, CDO, Misamis Oriental, Region X',
        'liza.torres@ustp.edu.ph',
        '2003-11-05',
        '09333333333',
        '3rd Year',
        'BSEd',
        'C',
        '2003-11-05'
    );