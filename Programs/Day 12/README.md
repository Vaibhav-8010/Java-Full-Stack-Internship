# Day 12 – React Routing

A beginner-friendly multi-page Student Learning Portal built with React, Vite, and React Router DOM.

## Task coverage
- Install and configure React Router.
- Create Home, About, Students, and Contact pages.
- Navigate without a full browser page reload using `Link` and `NavLink`.
- Use a dynamic route parameter: `/students/:studentId`.
- Display a basic 404 page for unknown URLs.

## Requirements
Install Node.js and npm. Internet access is needed for the first package installation.

## Run the project
1. Extract the ZIP and open this folder in VS Code.
2. Open the terminal in this folder.
3. Run:
   ```bash
   npm install
   npm run dev
   ```
4. Open the local URL printed by Vite, usually `http://localhost:5173/`.

For a production build, run `npm run build`.

## Folder structure
```text
Day12_React_Routing/
├── public/
├── src/
│   ├── components/
│   │   ├── Header.jsx
│   │   └── Footer.jsx
│   ├── pages/
│   │   ├── Home.jsx
│   │   ├── About.jsx
│   │   ├── Students.jsx
│   │   ├── StudentDetails.jsx
│   │   ├── Contact.jsx
│   │   └── NotFound.jsx
│   ├── App.jsx
│   ├── main.jsx
│   └── style.css
├── index.html
├── package.json
└── vite.config.js
```

## Important routes
| URL | Page |
|---|---|
| `/` | Home |
| `/about` | About |
| `/students` | Students list |
| `/students/101` | Student profile |
| `/students/102` | Student profile |
| `/students/103` | Student profile |
| `/contact` | Contact |
| Any unknown URL | 404 page |

## Concepts
- **BrowserRouter:** Wraps the app in `main.jsx` and enables URL-based routing.
- **Routes and Route:** In `App.jsx`, `Routes` contains the route definitions; each `Route` maps a path to a component.
- **Link:** Navigates between app pages without a full page reload.
- **NavLink:** Similar to Link, but provides an active state for styling the current navigation item.
- **Dynamic route parameter:** `/students/:studentId` contains a variable URL segment. `useParams()` reads it; `/students/101` gives `studentId` as `"101"`.
- **404 route:** The `*` path catches URLs that do not match another route.

## Navigation flow
The browser loads `index.html`, React starts from `main.jsx`, and `BrowserRouter` makes routing available. `App.jsx` matches the current URL and renders the corresponding page. Clicking a `Link` or `NavLink` changes the URL and renders the new page without a full browser reload.

## Practice tests
1. Click Home, About, Students, and Contact.
2. Open `/students/101` and view its student profile.
3. Open `/students/999` and see the student-specific not-found message.
4. Open `/unknown-page` and see the general 404 page.
5. Test browser Back and Forward buttons.

## Limitations
Student data and contact details are sample hardcoded values. There is no backend or database. The contact page does not send messages.

## Git commands
Run from the root of your internship Git repository after copying this project folder into it:
```bash
git status
git add .
git commit -m "Completed Day 12 React Routing"
git push origin main
```
