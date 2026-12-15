import Header from "./components/Header.jsx";
import Home from "./components/Home.jsx";
import Footer from "./components/Footer.jsx";

function App() {
  // These values are passed to child components as props.
  return (
    <div className="app">
      <Header portalName="Student Learning Portal" day={10} />
      <main><Home studentName="Internship Student" course="Java Full Stack Development" topic="React.js Introduction" /></main>
      <Footer year={2026} message="Built as a Day 10 React practice project." />
    </div>
  );
}
export default App;