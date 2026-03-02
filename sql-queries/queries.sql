-- Query 1: Find all sessions a specific attendee is registered for (given their email)
-- Example: Find sessions for attendee with email 'john.doe@example.com'
SELECT 
    s.session_id,
    s.title,
    s.session_date,
    s.session_time,
    CONCAT(sp.first_name, ' ', sp.last_name) AS speaker_name
FROM Sessions s
JOIN Registrations r ON s.session_id = r.session_id
JOIN Attendees a ON r.attendee_id = a.attendee_id
JOIN Speakers sp ON s.speaker_id = sp.speaker_id
WHERE a.email = 'john.doe@example.com'
ORDER BY s.session_date, s.session_time;

-- Query 2: Given a session title, list all attendees registered for that session
-- Example: Find all attendees for 'Scaling Microservices in the Cloud'
SELECT 
    a.attendee_id,
    CONCAT(a.first_name, ' ', a.last_name) AS attendee_name,
    a.email,
    a.organization
FROM Attendees a
JOIN Registrations r ON a.attendee_id = r.attendee_id
JOIN Sessions s ON r.session_id = s.session_id
WHERE s.title = 'Scaling Microservices in the Cloud'
ORDER BY a.last_name, a.first_name;

-- Query 3: Retrieve the schedule (title, time, and speaker) for all sessions presented by a specific speaker
-- Example: Find all sessions presented by speaker with email 'alice.johnson@example.com'
SELECT 
    s.session_id,
    s.title,
    s.session_date,
    s.session_time,
    CONCAT(sp.first_name, ' ', sp.last_name) AS speaker_name,
    sp.topic_specialty
FROM Sessions s
JOIN Speakers sp ON s.speaker_id = sp.speaker_id
WHERE sp.email = 'alice.johnson@example.com'
ORDER BY s.session_date, s.session_time;

-- Query 4: Find all attendees attending at least one session from a specific speaker
-- Example: Find attendees attending sessions from speaker 'Alice Johnson'
SELECT DISTINCT
    a.attendee_id,
    CONCAT(a.first_name, ' ', a.last_name) AS attendee_name,
    a.email,
    a.organization
FROM Attendees a
JOIN Registrations r ON a.attendee_id = r.attendee_id
JOIN Sessions s ON r.session_id = s.session_id
JOIN Speakers sp ON s.speaker_id = sp.speaker_id
WHERE CONCAT(sp.first_name, ' ', sp.last_name) = 'Alice Johnson'
ORDER BY a.last_name, a.first_name;

-- Query 5: List all sessions occurring on a specific date
-- Example: Find all sessions on '2026-03-05'
SELECT 
    s.session_id,
    s.title,
    s.session_time,
    CONCAT(sp.first_name, ' ', sp.last_name) AS speaker_name,
    COUNT(r.registration_id) AS attendee_count
FROM Sessions s
JOIN Speakers sp ON s.speaker_id = sp.speaker_id
LEFT JOIN Registrations r ON s.session_id = r.session_id
WHERE s.session_date = '2026-03-05'
GROUP BY s.session_id, s.title, s.session_time, sp.first_name, sp.last_name
ORDER BY s.session_time;