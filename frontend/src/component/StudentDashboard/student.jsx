import React, { useEffect, useState } from "react";
import API from "../api/axios";

function StudentDashboard() {
  const [today, setToday] = useState([]);

  const markAttendance = async () => {
    try {
      await API.post("/attendances/mark", { exam_id: 1 }); // You can dynamically set exam_id
      alert("Marked present!");
      fetchToday();
    } catch (err) {
      alert("Error marking attendance");
    }
  };

  const fetchToday = async () => {
    const res = await API.get("/attendances/today");
    setToday(res.data);
  };

  useEffect(() => {
    fetchToday();
  }, []);

  return (
    <div>
      <h2>Student Dashboard</h2>
      <button onClick={markAttendance}>Mark Today’s Attendance</button>
      <ul>
        {today.map((a) => (
          <li key={a.id}>
            Exam ID: {a.exam_id} | Status: {a.status ? "Present" : "Absent"}
          </li>
        ))}
      </ul>
    </div>
  );
}

export default StudentDashboard;
