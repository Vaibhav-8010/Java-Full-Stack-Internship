function StudentDetails({ student, onReset }) {
  return (
    <section className="card details-card">
      <div className="card-heading">
        <div>
          <p className="eyebrow">SUBMITTED INFORMATION</p>
          <h2>Student Details</h2>
        </div>
        <span className="step-number">02</span>
      </div>

      {student ? (
        <div className="student-result">
          <div className="success-icon">✓</div>
          <h3>Registration complete</h3>
          <p className="result-intro">The submitted details are displayed below.</p>
          <dl className="details-list">
            <div><dt>Full name</dt><dd>{student.name}</dd></div>
            <div><dt>Email address</dt><dd>{student.email}</dd></div>
            <div><dt>Selected course</dt><dd>{student.course}</dd></div>
          </dl>
          <button className="btn secondary full-width" type="button" onClick={onReset}>
            Remove displayed details
          </button>
        </div>
      ) : (
        <div className="empty-state">
          <div className="empty-icon">＋</div>
          <h3>No registration yet</h3>
          <p>After you submit a valid form, your student details will appear here.</p>
        </div>
      )}
    </section>
  );
}

export default StudentDetails;
