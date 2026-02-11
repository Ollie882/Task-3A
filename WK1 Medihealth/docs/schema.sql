--- ADDING SCHEMA ---
--- CODE TO CREATE TABLE ---
CREATE TABLE appointments (
    appointment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    patient_name TEXT NOT NULL,
    booking_date TIMESTAMP NOT NULL,
    previous_problems TEXT[] NOT NULL,
    phone TEXT NOT NULL,
    email TEXT NOT NULL,
    patient_address TEXT NOT NULL,
    next_kin TEXT NOT NULL
);



--- CODE TO INSERT SAMPLE DATA ---
INSERT INTO appointments
(patient_name, booking_date, previous_problems, phone, email, patient_address, next_kin)
VALUES
('Sarah Johnson', '2025-01-10 09:30', ARRAY['asthma'], '07111 123456', 'sarah.j@example.com', '12 Oak Lane, Bristol', 'Michael Johnson'),

('Thomas Wright', '2025-01-11 14:00', ARRAY['hypertension'], '07222 223344', 'thomas.w@example.com', '33 River Road, York', 'Emma Wright'),

('Lily Carter', '2025-01-12 11:15', ARRAY['eczema'], '07333 334455', 'lily.c@example.com', '5 Green Street, Liverpool', 'John Carter'),

('Daniel Hughes', '2025-01-13 16:45', ARRAY['migraine', 'anxiety'], '07444 445566', 'daniel.h@example.com', '9 Hilltop Close, Manchester', 'Rebecca Hughes'),

('Emily Turner', '2025-01-14 10:00', ARRAY['none'], '07555 556677', 'emily.t@example.com', '21 Meadow View, Leeds', 'Sophie Turner'),

('George Patel', '2025-01-15 15:20', ARRAY['diabetes'], '07666 667788', 'george.p@example.com', '44 Pine Avenue, Birmingham', 'Anita Patel'),

('Charlotte Evans', '2025-01-16 13:40', ARRAY['arthritis'], '07777 778899', 'charlotte.e@example.com', '8 Brookside, Cardiff', 'Henry Evans'),

('Jacob Morris', '2025-01-17 08:50', ARRAY['high cholesterol'], '07888 889900', 'jacob.m@example.com', '19 Birch Road, Southampton', 'Laura Morris'),

('Grace Bennett', '2025-01-18 12:30', ARRAY['seasonal allergies'], '07999 990011', 'grace.b@example.com', '2 Rose Terrace, Newcastle', 'Oliver Bennett'),

('William Harris', '2025-01-19 17:10', ARRAY['back pain'], '07000 001122', 'william.h@example.com', '56 Elm Grove, Sheffield', 'Lucy Harris');