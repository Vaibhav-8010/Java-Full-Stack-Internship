import { useState } from "react";

const initialForm = {
  name: "",
  email: "",
  course: ""
};

function RegistrationForm({ onRegister }) {
  // Each input is controlled by React state.
  const [formData, setFormData] = useState(initialForm);
  const [errors, setErrors] = useState({});
  const [submitted, setSubmitted] = useState(false);

  function handleChange(event) {
    const { name, value } = event.target;

    // Spread operator keeps the other input values unchanged.
    setFormData((previousData) => ({
      ...previousData,
      [name]: value
    }));

    // Clear the field's old error as the user corrects it.
    setErrors((previousErrors) => ({
      ...previousErrors,
      [name]: ""
    }));
    setSubmitted(false);
  }

  function validateForm() {
    const newErrors = {};
    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (!formData.name.trim()) {
      newErrors.name = "Please enter your full name.";
    } else if (formData.name.trim().length < 2) {
      newErrors.name = "Name must contain at least 2 characters.";
    }

    if (!formData.email.trim()) {
      newErrors.email = "Please enter your email address.";
    } else if (!emailPattern.test(formData.email.trim())) {
      newErrors.email = "Please enter a valid email address.";
    }

    if (!formData.course) {
      newErrors.course = "Please select a course.";
    }

    return newErrors;
  }

  function handleSubmit(event) {
    event.preventDefault();
    const validationErrors = validateForm();
    setErrors(validationErrors);

    if (Object.keys(validationErrors).length > 0) {
      setSubmitted(false);
      return;
    }

    const student = {
      name: formData.name.trim(),
      email: formData.email.trim(),
      course: formData.course
    };

    onRegister(student);
    setSubmitted(true);
  }

  function handleClear() {
    setFormData(initialForm);
    setErrors({});
    setSubmitted(false);
    onRegister(null);
  }

  return (
    <section className="card form-card">
      <div className="card-heading">
        <div>
          <p className="eyebrow">REGISTRATION FORM</p>
          <h2>Enter your details</h2>
        </div>
        <span className="step-number">01</span>
      </div>

      <form onSubmit={handleSubmit} noValidate>
        <div className="field">
          <label htmlFor="name">Full name</label>
          <input
            id="name"
            name="name"
            type="text"
            placeholder="e.g. Vaibhav Satale"
            value={formData.name}
            onChange={handleChange}
            aria-invalid={Boolean(errors.name)}
            aria-describedby={errors.name ? "name-error" : undefined}
          />
          {errors.name && <small id="name-error" className="error">{errors.name}</small>}
        </div>

        <div className="field">
          <label htmlFor="email">Email address</label>
          <input
            id="email"
            name="email"
            type="email"
            placeholder="e.g. student@example.com"
            value={formData.email}
            onChange={handleChange}
            aria-invalid={Boolean(errors.email)}
            aria-describedby={errors.email ? "email-error" : undefined}
          />
          {errors.email && <small id="email-error" className="error">{errors.email}</small>}
        </div>

        <div className="field">
          <label htmlFor="course">Select course</label>
          <select
            id="course"
            name="course"
            value={formData.course}
            onChange={handleChange}
            aria-invalid={Boolean(errors.course)}
            aria-describedby={errors.course ? "course-error" : undefined}
          >
            <option value="">Choose your course</option>
            <option value="Java Full Stack Development">Java Full Stack Development</option>
            <option value="Python Development">Python Development</option>
            <option value="Web Development">Web Development</option>
            <option value="Data Science">Data Science</option>
            <option value="Android Development">Android Development</option>
          </select>
          {errors.course && <small id="course-error" className="error">{errors.course}</small>}
        </div>

        <div className="form-actions">
          <button className="btn primary" type="submit">Submit Registration</button>
          <button className="btn secondary" type="button" onClick={handleClear}>Clear Form</button>
        </div>

        {submitted && (
          <p className="success-message" role="status">
            Registration submitted successfully!
          </p>
        )}
      </form>
    </section>
  );
}

export default RegistrationForm;
