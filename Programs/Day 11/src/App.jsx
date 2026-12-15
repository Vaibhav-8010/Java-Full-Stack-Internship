import { useState } from "react";
import Header from "./components/Header.jsx";
import RegistrationForm from "./components/RegistrationForm.jsx";
import StudentDetails from "./components/StudentDetails.jsx";
import Footer from "./components/Footer.jsx";

function App() {
  // State stores the submitted student record.
  const [registeredStudent, setRegisteredStudent] = useState(null);

  function handleRegistration(studentData) {
    setRegisteredStudent(studentData);
  }

  function handleReset() {
    setRegisteredStudent(null);
  }

  return (
    <div className="app">
      <Header title="Student Learning Portal" subtitle="DAY 11 · REACT FORMS & STATE" />
      <main className="container">
        <section className="intro">
          <p className="eyebrow">JAVA FULL STACK INTERNSHIP</p>
          <h1>Student Registration</h1>
          <p>Enter your details below. React state updates the page when the form is submitted.</p>
        </section>

        <div className="content-grid">
          <RegistrationForm onRegister={handleRegistration} />
          <StudentDetails student={registeredStudent} onReset={handleReset} />
        </div>
      </main>
      <Footer />
    </div>
  );
}

export default App;
