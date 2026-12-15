# Day 11 – React Components, State & Forms

## Task-sheet objectives
This project follows the Day 11 task: create a student registration form in React, capture name/email/course, display submitted details, add basic validation and update the UI using state.

## Project overview
A responsive React student registration form built with functional components, controlled inputs, `useState`, event handling and conditional rendering.

## Folder structure
```text
Day11_React_Components_State_Forms/
├── public/
├── src/
│   ├── components/
│   │   ├── Header.jsx
│   │   ├── RegistrationForm.jsx
│   │   ├── StudentDetails.jsx
│   │   └── Footer.jsx
│   ├── App.jsx
│   ├── main.jsx
│   └── style.css
├── index.html
├── package.json
├── vite.config.js
└── README.md
```

## Requirements
- Node.js and npm
- Internet connection for initial dependency installation

Check:
```bash
node -v
npm -v
```

## Run locally
Open this project folder in VS Code and run:
```bash
npm install
npm run dev
```
Open the local URL shown in the terminal (usually `http://localhost:5173/`). Keep the terminal open while using the application.

Build for production:
```bash
npm run build
```

## Features
1. Capture student full name, email and course.
2. Keep form fields controlled by React state.
3. Validate empty fields, name length and email format.
4. Display field-specific validation messages.
5. Display submitted details after successful validation.
6. Clear the form and remove the displayed registration.

## Concepts demonstrated
- Functional components: Header, RegistrationForm, StudentDetails and Footer.
- Props: parent passes callback and student data to child components.
- `useState`: stores input values, validation errors, submitted state and registered student.
- Event handling: `onChange`, `onSubmit` and `onClick`.
- Controlled components: input values are connected to React state.
- Form handling: submit event uses `preventDefault()`.
- Conditional rendering: show either empty state or submitted details.
- Validation: checks required fields, minimum name length and basic email format.

## How the data moves
1. The user types into the form.
2. `handleChange` updates `formData` using `setFormData`.
3. On submit, `validateForm` checks the values.
4. If errors exist, messages are displayed and no registration is submitted.
5. If valid, `onRegister(student)` sends the student object to the parent `App`.
6. `App` updates `registeredStudent` state.
7. `StudentDetails` receives the student through props and displays it.

## Test the form
- Submit all fields empty: required-field errors should appear.
- Enter a one-character name: name-length error should appear.
- Enter an invalid email such as `abc`: email error should appear.
- Enter valid name, email and course: success message and student details should appear.
- Click Clear Form: form fields and displayed details should clear.

## Important notes
- This is a frontend practice project. It does not save data to a database or send it to a server.
- The registration details are held in React state and disappear when the page is refreshed.
- Email validation is basic client-side validation, not proof that an email address exists.

## Git commands
Run these commands from the root of your existing internship repository after copying this project folder into it:
```bash
git status
git add .
git commit -m "Completed Day 11 React Components State and Forms"
git push origin main
```
