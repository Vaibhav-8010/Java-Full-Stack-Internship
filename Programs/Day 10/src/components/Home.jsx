const learningTopics = [
  { number: "01", title: "Components", description: "Build a page using small, reusable UI parts." },
  { number: "02", title: "JSX", description: "Write HTML-like markup inside JavaScript." },
  { number: "03", title: "Props", description: "Pass information from a parent to a child component." }
];

function Home({ studentName, course, topic }) {
  return <div className="container home">
    <section className="hero"><div className="hero-copy">
      <p className="eyebrow">JAVA FULL STACK INTERNSHIP · DAY 10</p>
      <h1>Welcome to your React learning space.</h1>
      <p className="hero-description">Learn how a React application is built with reusable components and how information moves through props.</p>
      <a className="hero-link" href="#learning">Explore today's learning <span>→</span></a>
    </div><div className="react-visual" aria-label="React learning illustration"><i></i><i></i><i></i><b>R</b></div></section>
    <section className="welcome-card"><div className="avatar">{studentName.charAt(0).toUpperCase()}</div><div>
      <p className="eyebrow">YOUR LEARNING DASHBOARD</p><h2>Hello, {studentName}!</h2>
      <p>You are learning <strong>{topic}</strong> as part of {course}.</p>
    </div><span className="status">In progress</span></section>
    <section id="learning" className="learning-section"><div className="section-title"><div>
      <p className="eyebrow">TODAY'S FUNDAMENTALS</p><h2>What you will learn</h2>
    </div><span className="topic-count">3 key concepts</span></div>
    <div className="topic-grid">{learningTopics.map(item => <article className="topic-card" key={item.number}>
      <span className="topic-number">{item.number}</span><h3>{item.title}</h3><p>{item.description}</p>
    </article>)}</div></section>
    <section className="props-note"><div className="props-icon">&lt;/&gt;</div><div>
      <h2>One component, different information</h2><p>This page receives its name, course and topic through props. The Header and Footer also receive their content from the App component.</p>
    </div></section>
  </div>;
}
export default Home;