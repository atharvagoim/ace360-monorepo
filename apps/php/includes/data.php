<?php
/**
 * Site content. Edit here to change copy; markup lives in /includes/sections.
 */

function icon(string $name, ?int $w = null, ?int $h = null, string $class = ''): string
{
    $size = ($w ? ' width="' . $w . '"' : '') . ($h ? ' height="' . $h . '"' : '');
    $cls  = $class ? ' class="' . $class . '"' : '';
    return '<img src="assets/icons/' . $name . '.svg" alt=""' . $size . $cls . '>';
}

function e(?string $s): string
{
    return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8');
}

$site = [
    'name'    => 'Sanitorium',
    'tagline' => 'DENTAL CARE & HEALTH CLINIC',
    'phone'   => '+01 234 567 890',
    'email'   => 'info@sanitoriumdental.com',
    'hours'   => 'Mon - Sat: 8:00 AM - 7:00 PM',
];

$nav = [
    ['HOME', 'index.php', true],
    ['ABOUT US', '#about', false],
    ['PAGES', '#', false],
    ['SERVICES', '#services', false],
    ['DOCTORS', '#doctors', false],
    ['BLOG', '#news', false],
    ['CONTACT US', '#contact', false],
];

$strip = [
    ['strip-phone', 'Call Today: 00 1234 5678', 'Emergency Dental Care 24/7', 16, 16],
    ['strip-clock', 'Open Hours', 'Mon - Sat: 8:00am - 7:00pm, Sun: Closed', 16, 16],
    ['strip-calendar', 'Make an Appointment', 'Online Instant Booking', 14, 16],
];

$promo = [
    ['blue', 'promo-shield', 28, 30, 'TOOTH PROTECTION',
        ['Advanced preventive dentistry safeguards your teeth', 'against decay, fractures, and periodontal conditions', 'with proactive care.']],
    ['orange', 'promo-tooth', 23, 26, 'TEETH WHITENING',
        ['State-of-the-art laser whitening therapies that gently', 'restore brilliant natural brightness up to eight shades', 'lighter.']],
    ['dark', 'promo-diamond', 30, 27, 'COSMETIC DENTISTRY',
        ['Veneers, implants, smile aligners, and aesthetic', 'restorations crafted to create the balanced, confident', 'smile you deserve.']],
];

$welcomeFeatures = [
    ['feat-dentist', 16, 18, 'CERTIFIED DENTISTS',
        ['Board-certified dental specialists with international accreditations and continual post-graduate', 'clinical training.']],
    ['feat-clinic', 23, 18, 'PROFESSIONAL DENTAL CLINIC',
        ['Fully sanitized surgical suites equipped with 3D digital imaging, intraoral scanners, and tranquil', 'ergonomics.']],
    ['feat-heart', 18, 15, 'COMPREHENSIVE DENTAL SERVICES',
        ['From pediatric checkups to full arch implant rehabilitation, all treatment plans are customized under', 'one roof.']],
];

$services = [
    ['svc-shield', 23, 24, 'TOOTH PROTECTION',
        ['Comprehensive sealants, fluoride treatments, and routine', 'exams to protect enamel against cavities and periodontal', 'disease.']],
    ['svc-implant', 24, 24, 'DENTAL IMPLANT',
        ['Titanium biocompatible fixtures providing durable, natural', 'replacements for missing teeth with long-lasting structural', 'strength.']],
    ['svc-whitening', 26, 24, 'TOOTH WHITENING',
        ['Professional in-office whitening methods that gently', 'eliminate stubborn stains and brighten tooth enamel in one', 'quick visit.']],
    ['svc-cosmetic', 24, 24, 'COSMETIC DENTISTRY',
        ['Custom porcelain veneers, bonding, and aesthetic', 'realignment to sculpt symmetry and harmonize your facial', 'balance.']],
    ['svc-calculus', 24, 24, 'DENTAL CALCULUS',
        ['Ultrasonic deep scaling and root planing to eliminate', 'calculus, plaque accumulation, and prevent gingival', 'irritation.']],
    ['svc-prevention', 23, 24, 'PREVENTION',
        ['Early detection diagnostics, digital bite evaluations, and', 'personalized home dental maintenance routines.']],
];

$advantages = [
    ['adv-card', 23, 18, ['ACCEPTING INSURANCE CARDS'],
        ['Direct billing with all premier health', 'insurance carriers for streamlined claims.']],
    ['adv-chip', 20, 20, ['USING INNOVATIVE TECHNOLOGY'],
        ['Low-radiation 3D imaging, intraoral', 'cameras, and computer-guided implant', 'precision.']],
    ['adv-medal', 20, 20, ['GUARANTEE SUCCESS OF', 'TREATMENTS'],
        ['Clinically proven restorative methodologies', 'backed by solid medical guarantees.']],
    ['adv-doctor', 18, 20, ['CERTIFIED DENTIST DOCTORS'],
        ['Skilled specialists dedicated to empathetic', 'patient care and continual clinical', 'excellence.']],
];

$stats = [
    ['15+', 'YEARS EXPERIENCE'],
    ['78', 'AWARDS COMPLETED'],
    ['198', 'WORKING DOCTORS'],
    ['14', 'DENTAL PROCEDURES'],
    ['1000+', 'FREE CONSULTATION'],
];

$doctors = [
    ['Michael Patrick', 'DENTIST SPECIALIST', 'doctor-1'],
    ['Steven Doe', 'IMPLANTOLOGIST', 'doctor-2'],
    ['Medline Hess', 'ORTHODONTIST', 'doctor-3'],
    ['John Doe', 'COSMETIC SURGEON', 'doctor-4'],
];

$news = [
    ['news-1', 'Oct 24, 2024', '3 Comments', ['NEW TECHNOLOGIES IN MODERN', 'RESTORATIVE CARE'],
        ['Explore how 3D imaging and laser dentistry are drastically', 'shortening procedural duration while improving long-term', 'comfort.']],
    ['news-2', 'Oct 18, 2024', '5 Comments', ['BEST DAILY PRACTICES FOR HEALTHY ENAMEL'],
        ['Simple dietary adjustments and proper brushing techniques to', 'safeguard your enamel against acidic wear and sensitivity.']],
    ['news-3', 'Oct 10, 2024', '2 Comments', ['WHAT TO EXPECT DURING YOUR FIRST DENTAL', 'IMPLANT'],
        ['A comprehensive walkthrough of the dental implant roadmap,', 'sedation choices, and healing intervals for seamless recovery.']],
];

$formServices = ['Tooth Protection', 'Dental Implant', 'Tooth Whitening', 'Cosmetic Dentistry', 'Dental Calculus', 'Prevention'];
$formDoctors  = ['Dr. Michael Patrick', 'Dr. Steven Doe', 'Dr. Medline Hess', 'Dr. John Doe'];

$footerServices = ['Dental Protection', 'Teeth Whitening', 'Dental Implants', 'Cosmetic Dentistry', 'Periodontal Scaling', 'Orthodontics & Braces'];
$footerLinks    = ['Home', 'About Clinic', 'Our Doctors', 'News & Articles', 'Online Booking', 'Contact Us'];
