function Header({ title, subtitle }) {
  return (
    <header className="site-header">
      <div className="container header-inner">
        <a className="brand" href="/">
          <span className="brand-mark">S</span>
          <span>{title}</span>
        </a>
        <span className="day-label">{subtitle}</span>
      </div>
    </header>
  );
}

export default Header;
