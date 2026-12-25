"""Put rates_2027.json into the page. Run after changing the rates or page.tpl."""
from pathlib import Path

here = Path(__file__).parent
page = (here / "page.tpl").read_text().replace("/*RATES*/", (here / "rates_2027.json").read_text().strip())
(here / "index.html").write_text(page)
