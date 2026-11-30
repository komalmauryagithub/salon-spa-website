<?php
/**
 * L'ÉTOILE LUXURY UNISEX HAIR SALON & SPA
 * Services Catalog API
 * 
 * Provides categorized service data for dynamic rendering and booking options.
 */

require_once __DIR__ . '/../includes/bootstrap.php';

try {
    $pdo = Database::getConnection();

    $catStmt = $pdo->query("SELECT id, slug, name, description FROM service_categories WHERE is_active = 1 ORDER BY display_order ASC");
    $categories = $catStmt->fetchAll();

    $srvStmt = $pdo->query("
        SELECT s.id, s.category_id, s.slug, s.name, s.short_description, s.gender_suitability, s.duration_minutes, s.price, s.image_url, s.is_featured, c.slug as category_slug
        FROM services s
        JOIN service_categories c ON s.category_id = c.id
        WHERE s.is_active = 1
        ORDER BY s.display_order ASC
    ");
    $services = $srvStmt->fetchAll();

    Response::success("Service catalog retrieved successfully.", [
        'count'      => count($services),
        'categories' => $categories,
        'services'   => $services,
        'source'     => 'mysql'
    ]);
} catch (Exception $e) {
    AppLogger::warning("Database offline while querying services catalog. Providing fallback response.");
    
    $fallbackCategories = [
        ['id' => 1, 'slug' => 'hair-architecture', 'name' => 'Hair Architecture', 'description' => 'Precision haircuts, styling and blow-dry'],
        ['id' => 2, 'slug' => 'color-highlights', 'name' => 'Color & Highlights', 'description' => 'Balayage, hair highlights and gloss treatments'],
        ['id' => 3, 'slug' => 'holistic-spa', 'name' => 'Holistic Spa', 'description' => 'Scalp therapy, Japanese head spa and skin facials'],
        ['id' => 4, 'slug' => 'curated-packages', 'name' => 'Curated Packages', 'description' => 'Combined salon and spa treatment packages']
    ];

    $fallbackServices = [
        ['id' => 1, 'category_id' => 1, 'slug' => 'haircut', 'name' => 'Precision Haircut & Blow-Dry', 'short_description' => 'Unisex haircut with consultation, wash and finish styling.', 'duration_minutes' => 60, 'price' => 1200.00, 'category_slug' => 'hair-architecture'],
        ['id' => 2, 'category_id' => 2, 'slug' => 'balayage', 'name' => 'Couture Balayage & Highlights', 'short_description' => 'Custom multi-dimensional hand-painted lightening & tone.', 'duration_minutes' => 150, 'price' => 4500.00, 'category_slug' => 'color-highlights'],
        ['id' => 3, 'category_id' => 3, 'slug' => 'hair-spa', 'name' => 'Japanese Head Spa & Scalp Therapy', 'short_description' => 'Micro-mist scalp cleansing, massage and hair bath.', 'duration_minutes' => 75, 'price' => 2200.00, 'category_slug' => 'holistic-spa'],
        ['id' => 4, 'category_id' => 1, 'slug' => 'keratin', 'name' => 'Botanical Keratin Smoothing Treatment', 'short_description' => 'Formaldehyde-free smoothing, frizz control and shine.', 'duration_minutes' => 150, 'price' => 4800.00, 'category_slug' => 'hair-architecture'],
        ['id' => 5, 'category_id' => 3, 'slug' => 'facial', 'name' => 'Radiant Glow Cellular Facial', 'short_description' => 'Peptide infusion, deep hydration and facial massage.', 'duration_minutes' => 60, 'price' => 2500.00, 'category_slug' => 'holistic-spa'],
        ['id' => 11, 'category_id' => 4, 'slug' => 'executive-package', 'name' => 'The Executive Revival Package', 'short_description' => 'Haircut, beard shaping, hot towel scalp wrap & facial.', 'duration_minutes' => 90, 'price' => 2500.00, 'category_slug' => 'curated-packages'],
        ['id' => 12, 'category_id' => 4, 'slug' => 'occasion-package', 'name' => 'The Occasion Suite Package', 'short_description' => 'Full event styling, party makeup and luxury manicure.', 'duration_minutes' => 180, 'price' => 6800.00, 'category_slug' => 'curated-packages']
    ];

    Response::success("Service catalog retrieved successfully (Showcase Fallback).", [
        'count'      => count($fallbackServices),
        'categories' => $fallbackCategories,
        'services'   => $fallbackServices,
        'source'     => 'showcase_fallback'
    ]);
}
