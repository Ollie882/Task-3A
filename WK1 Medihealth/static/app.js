// Supabase project settings
const API_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZwYXB4bXpicnBmcHhkYmxtY3ZmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQ4NDY0ODMsImV4cCI6MjA4MDQyMjQ4M30.0KHV2VnxJYF2ZID9tZQSvOY63jYzaWXAKgZgzrZHWdA"
const API_URL = "https://fpapxmzbrpfpxdblmcvf.supabase.co"

// Table for this project
const APPOINTMENTS_TABLE = "appointments";

// Wait for page to load
document.addEventListener("DOMContentLoaded", () => {
    const form = document.getElementById("appointment-form");

    form.addEventListener("submit", async (event) => {
        event.preventDefault();
        await addAppointment();
    });
});

async function addAppointment() {

    // 1. Read values from the form inputs
    const name = document.getElementById("nameInput").value.trim();
    const date = document.getElementById("dateInput").value;
    const problems = document.getElementById("previous_problems").value.trim();
    const phone = document.getElementById("phoneInput").value.trim();
    const email = document.getElementById("emailInput").value.trim();
    const address = document.getElementById("patient_address").value.trim();
    const nextKin = document.getElementById("next_kin").value.trim();

    // 2. Basic validation
    if (name === "" || date === "") {
        alert("Please fill in patient name and appointment date.");
        return;
    }

    // 3. Build request body using actual database column names
    const body = {
        patient_name: name,
        booking_date: date,
        previous_problems: problems.split(",").map(item => item.trim()), // converts text to array
        phone: phone,
        email: email,
        patient_address: address,
        next_kin: nextKin
    };

    // 4. Send data to Supabase
    try {
        const response = await fetch(`${API_URL}/rest/v1/${APPOINTMENTS_TABLE}`, {
            method: "POST",
            headers: {
                "apikey": API_KEY,
                "Authorization": `Bearer ${API_KEY}`,
                "Content-Type": "application/json",
                "Prefer": "return=minimal"
            },
            body: JSON.stringify(body)
        });

        if (!response.ok) {
            const err = await response.text();
            console.error("Supabase error:", err);
            alert("Could not add appointment.");
            return;
        }

        alert("Appointment booked successfully!");

        // 5. Clear form
        document.getElementById("appointment-form").reset();

        // Optionally refresh the list
        // loadAppointments();

    } catch (error) {
        console.error(error);
        alert("Something went wrong. Check the console.");
    }
}
