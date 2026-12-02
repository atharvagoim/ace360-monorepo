# Urban Threads — Shopify theme

Recreates the three provided screens (home, men's collection, product page) using Shopify Online Store 2.0.

## Install
1. Admin → Sales channels → Online Store → Themes → Add theme → Upload zip → upload `urban-threads-theme.zip`.
2. Import the demo catalogue: Products → Import → `products_import.csv` (10+2 products, SKUs MTS001…WSH002, colours/sizes, badge tags).
   Products with no uploaded photo automatically use the photos bundled in the theme (cropped from your screenshots); upload real photos any time and they take over.
3. Create collections `men`, `women`, `new-arrivals`, `best-sellers` (the Men collection should contain all products to match the screenshot; give it any title – the page heading "Men's Apparel & Essentials" is a theme setting for handle `men`).
4. Settings → General → set currency format to `₹{{amount_no_decimals}}`.
5. Create an automatic discount (10% off) if you want the "Complete the look" bundle price to be honoured at checkout.

## Product tags used
`Men`/`Women`, `cat:t-shirts|jeans|shirts`, `fabric:<name>`, `badge:<Label>:<light|dark|accent>`, `spec:240 GSM`.

## Notes
- Collection filters, sort, tabs and pagination run client-side over up to 50 loaded products. The sidebar starts in the exact pre-selected state of the screenshot; the first click on a filter clears the decorative selections.
- Reviews, highlights, accordions, footer link lists are editable in the theme editor / snippets.
