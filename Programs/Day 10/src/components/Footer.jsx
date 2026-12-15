function Footer({ year, message }) {
  return <footer className="site-footer"><div className="container footer-content">
    <span>© {year} Student Learning Portal</span><span>{message}</span>
  </div></footer>;
}
export default Footer;