# Sanitorium Dental Clinic — PHP build

Pixel-matched to the Figma design (1280px frame).

## Run
    php -S localhost:8000     # from this folder, PHP 8+
then open http://localhost:8000. Or drop the folder into any Apache/Nginx+PHP docroot.

## Structure
- index.php — assembles the page
- includes/data.php — all copy, lists and icon helper
- includes/header.php, footer.php, sections/*.php — markup
- assets/css/style.css, assets/js/main.js, assets/img, assets/icons (exported from Figma)
- submit-appointment.php — validates the form (CSRF + honeypot) and appends to storage/appointments.jsonl

Desktop layout is the Figma design unchanged; small responsive rules only kick in below 1100px.
