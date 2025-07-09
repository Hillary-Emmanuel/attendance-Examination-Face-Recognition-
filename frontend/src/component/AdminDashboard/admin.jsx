import React, { useEffect, useState } from "react";
import API from "../api/axios";

function AdminDashboard() {
  const [attendances, setAttendances] = useState([]);

  const fetchAttendances = async () => {
    const res = await API.get("/attendances");
    setAttendances(res.data);
  };

  useEffect(() => {
    fetchAttendances();
  }, []);

  return (
    <div>
      <h2>Admin Dashboard</h2>
      <ul>
        {attendances.map((a) => (
          <li key={a.id}>
            Student ID: {a.student_id} | Exam ID: {a.exam_id} | Status:{" "}
            {a.status ? "Present" : "Absent"}
          </li>
        ))}
      </ul>
    </div>
  );
}

export default AdminDashboard;
