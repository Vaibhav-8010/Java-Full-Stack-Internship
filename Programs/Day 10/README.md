# Day 10 – React.js Introduction with Vite

## Task-sheet objectives
Create a React application using Vite, understand `src` and `public`, create Header, Footer and Home components, pass information using props, and run the app locally.

## Project
A responsive Student Learning Portal built with React functional components and JSX. `App` passes values to `Header`, `Home` and `Footer` using props.

## Structure
```text
Day10_React_Vite_Introduction/
├── public/
│   └── README.txt
├── src/
│   ├── components/
│   │   ├── Header.jsx
│   │   ├── Home.jsx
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
Install Node.js and npm. Check with `node -v` and `npm -v`. Internet is needed for the first dependency installation.

## Run locally
Open the project folder in VS Code terminal:
```bash
npm install
npm run dev
```
Open the local URL printed by Vite (usually `http://localhost:5173/`). Keep the terminal running.

For a production build:
```bash
npm run build
```

## File purpose
- `index.html`: contains the `root` element where React mounts.
- `src/main.jsx`: entry point; uses `createRoot()` to render `App`.
- `src/App.jsx`: parent component; defines values and passes props.
- `src/components/`: reusable UI components.
- `src/style.css`: page styling.
- `public/`: static files served from the website root.
- `package.json`: dependencies and npm scripts.
- `vite.config.js`: Vite configuration and React plugin.

## Concepts demonstrated
- React: JavaScript library for building user interfaces.
- Component: reusable part of a user interface.
- Functional component: JavaScript function that returns JSX.
- JSX: HTML-like syntax inside JavaScript.
- Props: read-only values passed from parent to child.
- Vite: development server and build tool.

## Props flow
- `App` passes `portalName` and `day` to `Header`.
- `App` passes `studentName`, `course` and `topic` to `Home`.
- `App` passes `year` and `message` to `Footer`.

## Notes
This is a frontend learning project; it has no backend or database. Props flow from parent to child. The public folder is included and documented, but no external assets are required.

## Git commands
Run from the root of your existing internship repository after copying this project folder into it:
```bash
git status
git add .
git commit -m "Completed Day 10 React Introduction with Vite"
git push origin main
```
