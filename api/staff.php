<?php
/**
 * VEDA LUXURY UNISEX SALON & SPA
 * Stylist & Spa Team API
 * 
 * Provides active team profiles matching team.html and booking selectors.
 */

require_once __DIR__ . '/../includes/bootstrap.php';

try {
    $pdo = Database::getConnection();

    $stmt = $pdo->query("
        SELECT id, slug, full_name, role_title, bio, specialties, experience_years, avatar_url, working_days, is_available
        FROM staff
        WHERE is_available = 1
        ORDER BY display_order ASC
    ");
    $staff = $stmt->fetchAll();

    Response::success("Stylist roster retrieved successfully.", [
        'count' => count($staff),
        'staff' => $staff,
        'source' => 'mysql'
    ]);
} catch (Exception $e) {
    AppLogger::warning("Database offline while querying staff roster. Providing showcase fallback.");
    
    $fallbackStaff = [
        ['id' => 1, 'slug' => 'pooja-sharma', 'full_name' => 'Pooja Sharma', 'role_title' => 'Founder & Creative Director', 'bio' => 'Celebrated for precision haircuts and bridal styling with over 14 years of expert training.', 'specialties' => 'Precision Cut, Layered Hair, Bridal Hair', 'experience_years' => 14, 'is_available' => 1],
        ['id' => 2, 'slug' => 'rahul-verma', 'full_name' => 'Rahul Verma', 'role_title' => 'Lead Colorist & Balayage Director', 'bio' => 'Rahul crafts seamless, multidimensional highlights, global color and gloss suited to every texture.', 'specialties' => 'Balayage, Global Color, Hair Gloss', 'experience_years' => 11, 'is_available' => 1],
        ['id' => 3, 'slug' => 'vikram-singh', 'full_name' => 'Vikram Singh', 'role_title' => 'Master Barber & Grooming Lead', 'bio' => 'Master of modern fades, luxury hot towel shaves, and sharp beard grooming.', 'specialties' => 'Fade Cuts, Beard Shaping, Hot Towel Shave', 'experience_years' => 12, 'is_available' => 1],
        ['id' => 4, 'slug' => 'ananya-patel', 'full_name' => 'Ananya Patel', 'role_title' => 'Spa & Wellness Director', 'bio' => 'Specializing in Japanese head spa treatments, herbal skin facials, and anti-stress scalp therapy.', 'specialties' => 'Japanese Head Spa, Radiant Facials, Scalp Care', 'experience_years' => 10, 'is_available' => 1]
    ];

    Response::success("Stylist roster retrieved successfully (Showcase Fallback).", [
        'count'  => count($fallbackStaff),
        'staff'  => $fallbackStaff,
        'source' => 'showcase_fallback'
    ]);
}
