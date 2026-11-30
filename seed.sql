-- =============================================================================
-- VEDA LUXURY UNISEX SALON & SPA
-- Database Seed Data (Phase 3)
-- Sample realistic records for local testing and PHP backend integration
-- IMPORTANT: All customer names, reviews, and credentials are safe demonstration records.
-- =============================================================================

USE `letoile_salon_db`;

-- Temporarily disable foreign keys for clean sequential inserts
SET FOREIGN_KEY_CHECKS = 0;

-- -----------------------------------------------------------------------------
-- 1. Seed: users
-- Passwords are encrypted with standard BCrypt hash (PASSWORD_BCRYPT).
-- Sample default password for all seed accounts: Letoile@2026
-- Hash: $2y$10$wO3r2Lp8tK5W4lQ8FqG4heoFkU3P9M1sBvR5A7dE9eF1gH2iJ3kLm
-- -----------------------------------------------------------------------------
INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `role`, `is_active`, `created_at`) VALUES
(1, 'admin', 'admin@gmail.com', '$2y$12$TLDEukNMJV9RlXf12JWKP.jYdOxveCAWtg93ksqj9aHjW1M8dbHR2', 'admin', 1, NOW()),
(2, 'staff', 'staff@vedasalon.com', '$2y$10$wO3r2Lp8tK5W4lQ8FqG4heoFkU3P9M1sBvR5A7dE9eF1gH2iJ3kLm', 'receptionist', 1, NOW()),
(3, 'pooja_sharma', 'pooja@vedasalon.com', '$2y$10$wO3r2Lp8tK5W4lQ8FqG4heoFkU3P9M1sBvR5A7dE9eF1gH2iJ3kLm', 'stylist', 1, NOW()),
(4, 'rahul_verma', 'rahul@vedasalon.com', '$2y$10$wO3r2Lp8tK5W4lQ8FqG4heoFkU3P9M1sBvR5A7dE9eF1gH2iJ3kLm', 'stylist', 1, NOW()),
(5, 'vikram_singh', 'vikram@vedasalon.com', '$2y$10$wO3r2Lp8tK5W4lQ8FqG4heoFkU3P9M1sBvR5A7dE9eF1gH2iJ3kLm', 'stylist', 1, NOW()),
(6, 'ananya_patel', 'ananya@vedasalon.com', '$2y$10$wO3r2Lp8tK5W4lQ8FqG4heoFkU3P9M1sBvR5A7dE9eF1gH2iJ3kLm', 'stylist', 1, NOW()),
(7, 'user', 'user@gmail.com', '$2y$12$ifLH7xpmywTaSZZlSvLLceoA983IvYXS1xxr5BM2dPATuXPX5SlaW', 'customer', 1, NOW());

-- -----------------------------------------------------------------------------
-- 2. Seed: staff
-- Master stylists matching team.html
-- -----------------------------------------------------------------------------
INSERT INTO `staff` (`id`, `user_id`, `slug`, `full_name`, `role_title`, `bio`, `specialties`, `experience_years`, `avatar_url`, `working_days`, `is_available`, `display_order`) VALUES
(1, 3, 'pooja-sharma', 'Pooja Sharma', 'Founder & Creative Director', 'Trained in London and Mumbai, Pooja spent over 14 years crafting precision haircuts and bridal hair architecture. Specializes in face-framing cuts and weightless styling.', 'Precision Haircuts, Layered Styling, Bridal Hair', 14, 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=600&q=80', 'Tue,Wed,Thu,Sat', 1, 1),
(2, 4, 'rahul-verma', 'Rahul Verma', 'Lead Colourist & Balayage Director', 'Master colorist with 11+ years of expertise. Specializing in warm sunlit highlights, global hair coloring, seamless balayage, and restorative bond-care science.', 'Balayage, Global Color, Hair Gloss', 11, 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=600&q=80', 'Wed,Thu,Fri,Sun', 1, 2),
(3, 5, 'vikram-singh', 'Vikram Singh', 'Master Barber & Men\'s Grooming Lead', 'Master barber with 12+ years of grooming experience. Expert in modern fade haircuts, beard shaping, hot towel shaves, and scalp revival treatments.', 'Fade Cuts, Beard Shaping, Hot Towel Shave', 12, 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=600&q=80', 'Tue,Fri,Sat,Sun', 1, 3),
(4, 6, 'ananya-patel', 'Ananya Patel', 'Spa & Wellness Director', 'Certified wellness and spa director with 10+ years experience. Expert in relaxing hair spa treatments, anti-stress head massage, and glowing skin facials.', 'Japanese Head Spa, Radiant Facials, Scalp Care', 10, 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=600&q=80', 'Tue,Wed,Fri,Sat', 1, 4);

-- -----------------------------------------------------------------------------
-- 3. Seed: service_categories
-- Matches data-filter tabs on services.html, hair-services.html, and spa-services.html
-- -----------------------------------------------------------------------------
INSERT INTO `service_categories` (`id`, `slug`, `name`, `description`, `display_order`, `is_active`) VALUES
(1, 'haircuts', 'Haircuts & Precision Architecture', 'Geometric dry and wet haircutting structured to bone morphology.', 1, 1),
(2, 'colour', 'Couture Balayage & Dimensional Colour', 'Freehand painting, gloss toning, and bond building.', 2, 1),
(3, 'head-spa', 'Japanese Head Spa & Scalp Health', 'Micro-mist waterfall hydrotherapy and trichological care.', 3, 1),
(4, 'facials', 'Cellular Facials & Dermal Care', 'Enzyme peels, cryo-sculpting, and lymphatic drainage.', 4, 1),
(5, 'massage', 'Therapeutic Massages & Body Rituals', 'Volcanic hot stones, cedarwood oils, and deep tissue fascial reset.', 5, 1),
(6, 'barber', 'Barbering & Gentlemen\'s Grooming', 'Traditional hot towel straight-razor shaves and scissor fades.', 6, 1),
(7, 'bridal', 'Haute Bridal & Gala Celebrations', 'Editorial up-styling, veil pinning, and milestones.', 7, 1);

-- -----------------------------------------------------------------------------
-- 4. Seed: services
-- Complete catalog with realistic sample pricing matching frontend prototype
-- -----------------------------------------------------------------------------
INSERT INTO `services` (`id`, `category_id`, `slug`, `name`, `short_description`, `full_description`, `gender_suitability`, `duration_minutes`, `price`, `image_url`, `is_featured`, `is_active`, `display_order`) VALUES
(1, 1, 'haircut', 'Precision Haircut & Blow-Dry', 'Unisex precision haircut, refreshing wash & professional blow-dry.', 'Structured scissor and clipper cutting tailored to facial contours, hair texture, and daily lifestyle. Includes scalp cleanse and light blow-dry styling.', 'Unisex', 60, 1200.00, 'https://images.unsplash.com/photo-1562322140-8baeececf3df?auto=format&fit=crop&w=800&q=80', 1, 1, 1),
(2, 1, 'restyle', 'Textured Bob & Layered Restyle', 'Weightless layered haircut with volume and natural bounce.', 'Complete restyle or chic bob haircut tailored dry to highlight facial structure with minimal home maintenance.', 'Women', 75, 1800.00, 'https://images.unsplash.com/photo-1560066984-138dadb4c035?auto=format&fit=crop&w=800&q=80', 0, 1, 2),
(3, 2, 'balayage', 'Couture Balayage & Highlights', 'Hand-painted dimensional caramel or honey blonde highlights with gloss finish.', 'Freehand surface coloring with soft natural root melt. Finished with shine toner and deep bond repair conditioner.', 'Customized', 150, 4500.00, 'https://images.unsplash.com/photo-1519699047748-de8e457a634e?auto=format&fit=crop&w=800&q=80', 1, 1, 3),
(4, 2, 'highlights', 'Full Crown Dimensional Foils', 'Micro-foil highlights delivering full brightness from roots to ends.', 'Full crown foil highlights for radiant reflections. Includes gentle toner and protective moisture treatment.', 'Customized', 165, 3800.00, 'https://images.unsplash.com/photo-1527799820374-dcf8d9d4a388?auto=format&fit=crop&w=800&q=80', 0, 1, 4),
(5, 2, 'glaze', 'Illuminating Gloss & Root Melt', 'Shine-enhancing demi-permanent gloss that locks in hydration.', 'Acidic shine toner neutralizing brassy tones while adding mirror-like shine without lifting your natural hair base.', 'Unisex', 60, 1500.00, 'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=800&q=80', 0, 1, 5),
(6, 3, 'hair-spa', 'Japanese Ultrasonic Head Spa', 'Deep scalp cleanse, water mist waterfall, and pressure point head massage.', 'Herbal scalp exfoliation, gentle circular warm water halo, and shoulder massage using nourishing botanical oils.', 'Unisex', 75, 2200.00, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=800&q=80', 1, 1, 6),
(7, 3, 'peptide', 'Biotech Peptide Hair Repair', 'Molecular peptide deep conditioning to repair heat and color damage.', 'Repairs weakened keratin chains caused by coloring and heat styling. Restores natural elasticity, shine, and soft texture.', 'Unisex', 45, 2000.00, 'https://images.unsplash.com/photo-1544161515-4ab6ce6db874?auto=format&fit=crop&w=800&q=80', 0, 1, 7),
(8, 3, 'keratin', 'Botanical Keratin Smoothing Cure', 'Formaldehyde-free smoothing therapy for frizz-free, manageable hair.', 'Infuses botanical keratin and argan oil to smooth the hair cuticle and protect against Mumbai humidity for up to 4 months.', 'Unisex', 150, 4800.00, 'https://images.unsplash.com/photo-1519699047748-de8e457a634e?auto=format&fit=crop&w=800&q=80', 0, 1, 8),
(9, 4, 'facial', 'Radiant Glow Cellular Facial', 'Gentle fruit enzyme exfoliation, cooling globes & hydrating mask.', 'Deep pore cleansing, lymphatic face massage, cooling globes, and a brightening botanical mask for instant skin radiance.', 'Unisex', 60, 2500.00, 'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?auto=format&fit=crop&w=800&q=80', 1, 1, 9),
(10, 5, 'massage', 'Aromatherapy Hot Stone Massage', 'Heated volcanic basalt stones & calming essential oils.', 'Warm river stones glide along neck, back, and shoulders to melt muscle stiffness and calm body stress.', 'Unisex', 90, 2800.00, 'https://images.unsplash.com/photo-1544161515-4ab6ce6db874?auto=format&fit=crop&w=800&q=80', 1, 1, 10),
(11, 6, 'shave', 'Men\'s Royal Hot Towel Shave', 'Steamed herbal towels, warm lather shave & soothing aftershave balm.', 'Traditional hot towel prep, rich lather razor glide, and cool towel finish with nourishing face balm.', 'Men', 45, 850.00, 'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?auto=format&fit=crop&w=800&q=80', 0, 1, 11),
(12, 6, 'barber-cut', 'Men\'s Executive Cut & Styling', 'Scissor cut or fade paired with beard trim and quick scalp massage.', 'Scissor cut or fade with clean neck lines, beard contouring, hot towel rinse, and matte styling.', 'Men', 75, 1100.00, 'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?auto=format&fit=crop&w=800&q=80', 0, 1, 12),
(13, 7, 'bridal', 'Bridal Hair & Makeup Couture', 'Traditional and contemporary bridal hairstyling with makeup.', 'Exquisite bridal updo or open wave styling with floral/accessory setting and long-lasting waterproof bridal makeup.', 'Women', 120, 8500.00, 'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?auto=format&fit=crop&w=800&q=80', 1, 1, 13),
(14, 4, 'nails', 'Luxury Manicure & Spa Pedicure', 'Cuticle care, gentle scrub, warm paraffin dip & polish.', 'Gentle hand and foot exfoliating scrub, warm paraffin therapy, relaxing massage, and clean natural or gel polish finish.', 'Unisex', 75, 1400.00, 'https://images.unsplash.com/photo-1560066984-138dadb4c035?auto=format&fit=crop&w=800&q=80', 0, 1, 14);

-- -----------------------------------------------------------------------------
-- 5. Seed: staff_services
-- Stylist capabilities matrix
-- -----------------------------------------------------------------------------
INSERT INTO `staff_services` (`staff_id`, `service_id`, `custom_price`) VALUES
(1, 1, 1200.00), -- Pooja (Haircut)
(1, 2, 1800.00), -- Pooja (Restyle)
(1, 13, 8500.00),-- Pooja (Bridal)
(2, 3, 4500.00), -- Rahul (Balayage)
(2, 4, 3800.00), -- Rahul (Highlights)
(2, 5, 1500.00), -- Rahul (Glaze)
(3, 1, 1200.00), -- Vikram (Haircut)
(3, 11, 850.00),  -- Vikram (Shave)
(3, 12, 1100.00), -- Vikram (Executive Cut)
(4, 6, 2200.00), -- Ananya (Head Spa)
(4, 7, 2000.00), -- Ananya (Peptide)
(4, 9, 2500.00), -- Ananya (Facial)
(4, 10, 2800.00);-- Ananya (Massage)

-- -----------------------------------------------------------------------------
-- 6. Seed: offers
-- Multi-service packages matching packages.html
-- -----------------------------------------------------------------------------
INSERT INTO `offers` (`id`, `slug`, `title`, `badge_text`, `short_description`, `original_price`, `package_price`, `estimated_duration_minutes`, `included_features`, `is_featured`, `is_active`) VALUES
(1, 'executive-package', 'The Executive Revival', 'Gentlemen &bull; Short Hair', 'Complete sharp grooming and deep stress relief for urban professionals.', 3200.00, 2500.00, 90, '["Precision Scissor or Taper Fade Haircut", "Steamed Eucalyptus Towel Scalp Wrap", "Traditional Straight-Razor Beard Sculpt or Shave", "Cervical Neck Acupressure Tension Release", "Complimentary Espresso or Refreshing Beverage"]', 0, 1),
(2, 'radiance-package', 'The Signature Radiance', 'Most Requested', 'Holistic harmony combining precision hair sculpture, head spa, and cryo facial.', 5800.00, 4500.00, 135, '["Precision Geometric Haircut & Velvet Blowout", "Japanese Micro-Mist Waterfall Head Spa", "Cellular Cryo Radiance Gua Sha Facial", "Botanical Scalp Essence Take-Home Travel Gift"]', 1, 1),
(3, 'occasion-package', 'The Occasion Suite', 'Gala & Milestone', 'High-glamour preparation for galas, red carpet events, and celebrations.', 8500.00, 6800.00, 180, '["Haute Couture Chignon or Hollywood Waves", "Cellular Glow Primer Facial & Collagen Eye Patches", "Royal Russian Manicure with Gel Finish", "Chilled Glass of Sparkling Refreshment & Artisanal Treats"]', 0, 1),
(4, 'couples-package', 'The Duet Harmony Retreat', 'Private Duo Suite', 'Side-by-side restorative pampering in our private double treatment suite.', 9500.00, 7500.00, 120, '["Side-by-Side 60-Minute Hot Stone Massages", "Dual Japanese Head Spa Waterfall Sessions", "Organic Warm Foot Soak & Botanical Scrub", "Private Lounge Access with Seasonal Elixirs"]', 0, 1);

-- -----------------------------------------------------------------------------
-- 7. Seed: customers
-- Safe demonstration guest profiles (No real personal data)
-- -----------------------------------------------------------------------------
INSERT INTO `customers` (`id`, `user_id`, `first_name`, `last_name`, `email`, `phone`, `gender_preference`, `allergies_notes`, `is_vip`, `created_at`) VALUES
(1, 7, 'Pooja', 'Verma', 'user@gmail.com', '+91 98200 55192', 'Women\'s Styling Focus', 'Prefers sulfate-free lavender wash; loves silent appointments.', 1, '2026-09-15 10:30:00'),
(2, NULL, 'Arjun', 'Kapoor', 'arjun.k@example.org', '+91 98201 23456', 'Unisex / Flexible', 'Desk worker; chronic upper trapezius tension.', 0, '2026-10-01 14:15:00'),
(3, NULL, 'Priya', 'Sharma', 'priya.s@example.org', '+91 98202 34567', 'Women\'s Styling Focus', 'Past bleach highlights; needs bond repair.', 1, '2026-10-10 11:00:00'),
(4, NULL, 'Rohan', 'Mehta', 'rohan.m@example.org', '+91 98203 45678', 'Men\'s Barbering Focus', 'Sensitive neck skin; use pre-shave oil.', 0, '2026-10-18 16:45:00');

-- -----------------------------------------------------------------------------
-- 8. Seed: appointments
-- Sample schedule demonstrating various lifecycle statuses
-- -----------------------------------------------------------------------------
INSERT INTO `appointments` (`id`, `booking_reference`, `customer_id`, `staff_id`, `service_id`, `offer_id`, `appointment_date`, `appointment_time`, `duration_minutes`, `total_price`, `status`, `silent_appointment`, `notes`, `created_at`) VALUES
(1, 'VEDA-2026-A101', 1, 1, 1, NULL, '2026-11-03', '10:30:00', 60, 1200.00, 'confirmed', 1, 'Silent appointment requested. Precision cut with dry styling.', '2026-10-25 09:12:00'),
(2, 'VEDA-2026-A102', 2, 4, 6, NULL, '2026-11-03', '14:30:00', 75, 2200.00, 'confirmed', 0, 'First time head spa guest.', '2026-10-26 15:40:00'),
(3, 'VEDA-2026-A103', 3, 2, 3, NULL, '2026-11-04', '11:00:00', 150, 4500.00, 'pending', 0, 'Champagne balayage touch-up with pH gloss tone.', '2026-10-28 08:30:00'),
(4, 'VEDA-2026-A104', 4, 3, NULL, 1, '2026-11-05', '16:00:00', 90, 2500.00, 'confirmed', 0, 'Booked Executive Revival package.', '2026-10-28 17:05:00');

-- -----------------------------------------------------------------------------
-- 9. Seed: gallery_images
-- Matching portfolio categories on gallery.html
-- -----------------------------------------------------------------------------
INSERT INTO `gallery_images` (`id`, `category`, `title`, `image_url`, `alt_text`, `display_order`, `is_featured`, `is_active`) VALUES
(1, 'colour', 'Soft Champagne Balayage', 'https://images.unsplash.com/photo-1519699047748-de8e457a634e?auto=format&fit=crop&w=800&q=80', 'Soft champagne dimensional balayage hair coloring', 1, 1, 1),
(2, 'haircuts', 'Architectural Textured Bob', 'https://images.unsplash.com/photo-1562322140-8baeececf3df?auto=format&fit=crop&w=800&q=80', 'Modern textured razor bob precision cut', 2, 1, 1),
(3, 'haircuts', 'Tapered Fade & Beard Contour', 'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?auto=format&fit=crop&w=800&q=80', 'Executive men scissor cut and tailored beard trim', 3, 1, 1),
(4, 'spa', 'Ultrasonic Scalp Steam Cure', 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=800&q=80', 'Sensory head spa steam relaxation session', 4, 1, 1),
(5, 'spa', 'Cryo-Sculpting Facial', 'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?auto=format&fit=crop&w=800&q=80', 'Soothing facial treatment with cold globes', 5, 1, 1),
(6, 'interior', 'Private Styling Sanctuary', 'https://images.unsplash.com/photo-1560066984-138dadb4c035?auto=format&fit=crop&w=800&q=80', 'Veda private styling suite with minimalist mirrors', 6, 1, 1);

-- -----------------------------------------------------------------------------
-- 10. Seed: reviews
-- Matching guest feedback on reviews.html
-- -----------------------------------------------------------------------------
INSERT INTO `reviews` (`id`, `customer_id`, `service_id`, `staff_id`, `guest_name`, `guest_email`, `rating`, `review_title`, `review_text`, `status`, `is_featured`, `created_at`) VALUES
(1, 1, 1, 1, 'Priya Deshmukh', 'priya.d@example.org', 5, 'Flawless Haircut & Styling', 'Pooja transformed my thick hair into an effortless, bouncy style. The private suite and calming aromas made it the most peaceful salon visit I have ever had.', 'approved', 1, '2026-10-12 14:20:00'),
(2, 2, 6, 4, 'Arjun Kapoor', 'arjun.k@example.org', 5, 'Completely Relieved Stress', 'The Japanese Head Spa with Ananya eliminated months of accumulated desk tension. My scalp feels completely refreshed and my hair has a healthy, weightless bounce.', 'approved', 1, '2026-10-15 17:35:00'),
(3, 3, 3, 2, 'Sneha Reddy', 'sneha.r@example.org', 5, 'Unmatched Natural Balayage', 'Rahul\'s balayage technique is exceptional. The golden caramel tones blend seamlessly with my natural hair. Zero harsh lines, just luminous warm shine.', 'approved', 1, '2026-10-20 11:15:00'),
(4, 4, 12, 3, 'Rohan Mehta', 'rohan.m@example.org', 5, 'Best Men\'s Grooming in Town', 'Vikram gave me the cleanest scissor fade and traditional straight-razor shave. The eucalyptus hot towels and beard shaping are top class.', 'approved', 1, '2026-10-24 16:00:00');

-- -----------------------------------------------------------------------------
-- 11. Seed: contact_enquiries
-- Sample concierge notes matching contact.html
-- -----------------------------------------------------------------------------
INSERT INTO `contact_enquiries` (`id`, `full_name`, `email`, `phone`, `preferred_contact_method`, `subject`, `message`, `status`, `created_at`) VALUES
(1, 'Eleanor Vance', 'eleanor@example.org', '+91 98200 11223', 'Email', 'Bridal & Event Inquiries', 'Inquiring about private salon suite availability for bride and 4 attendants on next month.', 'in_progress', '2026-10-27 10:15:00'),
(2, 'Julianne Sterling', 'julianne@example.org', '+91 98200 44556', 'Phone Call', 'Custom Hair Color Advice', 'Past allergic reaction to ammoniated salon color; seeking ingredient list for your demi-permanent gloss.', 'responded', '2026-10-26 13:45:00');

-- -----------------------------------------------------------------------------
-- 12. Seed: salon_settings
-- System configuration constants
-- -----------------------------------------------------------------------------
INSERT INTO `salon_settings` (`setting_key`, `setting_value`, `setting_group`, `description`) VALUES
('salon_name', 'Veda Luxury Salon & Spa', 'general', 'Salon brand wordmark'),
('salon_tagline', 'Hair, Beauty & Holistic Spa Sanctuary', 'general', 'Editorial brand subtitle'),
('brand_color_ivory', '#F5EFE6', 'theme', 'Approved strict background color'),
('brand_color_champagne', '#C5A46D', 'theme', 'Approved strict accent color'),
('brand_color_charcoal', '#252321', 'theme', 'Approved strict typography and dark section color'),
('brand_color_white', '#FFFFFF', 'theme', 'Approved strict card surface color'),
('contact_address', '482 Linking Road, Bandra West, Mumbai, Maharashtra 400050', 'contact', 'Public address'),
('contact_phone', '+91 98200 55192', 'contact', 'Main receptionist telephone number'),
('contact_email', 'appointments@vedasalon.com', 'contact', 'Customer support and booking email'),
('contact_whatsapp', '+919820055192', 'contact', 'Direct WhatsApp concierge phone number without spaces'),
('hours_weekdays', '09:00 AM – 09:00 PM', 'hours', 'Tuesday through Friday hours'),
('hours_weekends', '09:30 AM – 08:30 PM', 'hours', 'Saturday and Sunday hours'),
('hours_monday', 'Open Daily (10:00 AM – 08:00 PM)', 'hours', 'Monday status'),
('appointment_deposit_percentage', '20', 'booking', 'Percentage required for online reservation deposit'),
('currency_symbol', '₹', 'booking', 'Active salon currency symbol');

-- Re-enable foreign key constraints
SET FOREIGN_KEY_CHECKS = 1;
