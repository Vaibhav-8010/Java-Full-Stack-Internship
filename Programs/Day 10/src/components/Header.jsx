function Header({ portalName, day }) {
  return <header className="site-header"><div className="container header-content">
    <a className="logo" href="/"><span className="logo-mark">R</span>{portalName}</a>
    <span className="day-pill">DAY {day} · REACT</span>
  </div></header>;
}
export default Header;