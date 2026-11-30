<?php
/**
 * VEDA LUXURY UNISEX SALON & SPA
 * Shared Administrative Navigation & Header Component
 * 
 * Strict Brand Theme: Ivory #F5EFE6, Champagne #C5A46D, Charcoal #252321, White #FFFFFF
 */

if (!isset($currentUser)) {
    $currentUser = Auth::user();
}
$activePage = $activeAdminPage ?? 'dashboard';
?>

<!-- TOP ADMIN BAR -->
<div class="top-bar admin-top-bar">
  <div class="container top-bar-inner">
    <div class="top-bar-left">
      <span class="top-bar-item">
        <strong>Veda Salon &amp; Spa</strong> &bull; Admin Management Portal
      </span>
    </div>
    <div class="top-bar-right admin-top-bar-right">
      <span class="top-bar-item">
        Signed in as: <strong><?php echo e($currentUser['username'] ?? 'Staff'); ?></strong> 
        <span style="display:inline-block; margin-left:4px; padding:2px 8px; font-size:0.7rem; font-weight:700; text-transform:uppercase; letter-spacing:0.06em; background:var(--color-champagne-subtle); color:var(--color-champagne-dark); border-radius:12px; border:1px solid var(--color-champagne-border);">
          <?php echo e(ucfirst($currentUser['role'] ?? 'Staff')); ?>
        </span>
      </span>
      <span class="top-bar-item">
        <a href="index.html" target="_blank" style="color:var(--color-champagne-dark); display:inline-flex; align-items:center; gap:4px;">
          <span>View Public Site</span>
          <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"></path><polyline points="15 3 21 3 21 9"></polyline><line x1="10" y1="14" x2="21" y2="3"></line></svg>
        </a>
      </span>
      <span class="top-bar-item">
        <a href="logout.php" style="color:#9E2A2B; font-weight:600;">Sign Out</a>
      </span>
    </div>
  </div>
</div>

<!-- SITE HEADER & NAV -->
<header class="site-header" role="banner">
  <div class="container nav-container">
    <a href="admin-dashboard.php" class="brand" aria-label="Veda Salon Admin Portal">
      <span class="brand-title">VEDA</span>
      <span class="brand-subtitle">SALON ADMIN</span>
    </a>

    <!-- Mobile Header Actions (Quick Sign Out & Menu Hamburger) -->
    <div class="admin-mobile-header-actions">
      <a href="logout.php" class="admin-quick-signout-btn" title="Sign Out of Admin" aria-label="Sign Out of Admin Console">
        <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path><polyline points="16 17 21 12 16 7"></polyline><line x1="21" y1="12" x2="9" y2="12"></line></svg>
        <span>Sign Out</span>
      </a>
      <button type="button" class="admin-nav-toggle" id="admin-mobile-toggle" aria-label="Toggle navigation menu">
        <span class="nav-toggle-bar"></span>
        <span class="nav-toggle-bar"></span>
        <span class="nav-toggle-bar"></span>
      </button>
    </div>

    <nav class="nav-links admin-nav-links" id="admin-navigation" aria-label="Administrative Navigation">
      <a href="admin-dashboard.php" class="nav-link <?php echo $activePage === 'dashboard' ? 'active' : ''; ?>">Dashboard</a>
      <a href="admin-appointments.php" class="nav-link <?php echo $activePage === 'appointments' ? 'active' : ''; ?>">Appointments</a>
      <a href="admin-customers.php" class="nav-link <?php echo $activePage === 'customers' ? 'active' : ''; ?>">Customers</a>
      <a href="admin-staff.php" class="nav-link <?php echo $activePage === 'staff' ? 'active' : ''; ?>">Staff</a>
      <a href="admin-services.php" class="nav-link <?php echo $activePage === 'services' ? 'active' : ''; ?>">Services</a>

      <!-- Desktop 'More' Dropdown for secondary admin links -->
      <div class="admin-nav-dropdown-wrapper">
        <button type="button" class="nav-link admin-nav-dropdown-btn <?php echo in_array($activePage, ['reports', 'offers', 'gallery', 'reviews', 'enquiries']) ? 'active' : ''; ?>" aria-haspopup="true" aria-expanded="false">
          <span>More</span>
          <svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" style="margin-top:1px;"><polyline points="6 9 12 15 18 9"></polyline></svg>
        </button>
        <div class="admin-nav-dropdown-content">
          <a href="admin-offers.php" class="admin-dropdown-item <?php echo $activePage === 'offers' ? 'active' : ''; ?>">Offers &amp; Packages</a>
          <a href="admin-gallery.php" class="admin-dropdown-item <?php echo $activePage === 'gallery' ? 'active' : ''; ?>">Gallery Photos</a>
          <a href="admin-reviews.php" class="admin-dropdown-item <?php echo $activePage === 'reviews' ? 'active' : ''; ?>">Client Reviews</a>
          <a href="admin-enquiries.php" class="admin-dropdown-item <?php echo $activePage === 'enquiries' ? 'active' : ''; ?>">Enquiries &amp; Contacts</a>
          <a href="admin-reports.php" class="admin-dropdown-item <?php echo $activePage === 'reports' ? 'active' : ''; ?>">Reports &amp; Analytics</a>
        </div>
      </div>

      <!-- Mobile-only secondary links shown directly in drawer -->
      <a href="admin-offers.php" class="nav-link admin-mobile-nav-item <?php echo $activePage === 'offers' ? 'active' : ''; ?>">Offers &amp; Packages</a>
      <a href="admin-gallery.php" class="nav-link admin-mobile-nav-item <?php echo $activePage === 'gallery' ? 'active' : ''; ?>">Gallery Photos</a>
      <a href="admin-reviews.php" class="nav-link admin-mobile-nav-item <?php echo $activePage === 'reviews' ? 'active' : ''; ?>">Client Reviews</a>
      <a href="admin-enquiries.php" class="nav-link admin-mobile-nav-item <?php echo $activePage === 'enquiries' ? 'active' : ''; ?>">Enquiries</a>
      <a href="admin-reports.php" class="nav-link admin-mobile-nav-item <?php echo $activePage === 'reports' ? 'active' : ''; ?>">Reports</a>

      <a href="admin-settings.php" class="nav-link <?php echo $activePage === 'settings' ? 'active' : ''; ?>">Settings</a>
      
      <!-- Admin Mobile Drawer User & Sign Out Footer (Strictly Hidden on Desktop) -->
      <div class="admin-drawer-footer">
        <div class="admin-drawer-user-pill">
          <span>Signed in as <strong><?php echo e($currentUser['username'] ?? 'Staff'); ?></strong> (<?php echo e(ucfirst($currentUser['role'] ?? 'Staff')); ?>)</span>
        </div>
        <a href="logout.php" class="btn btn-outline btn-sm admin-drawer-signout-btn">
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path><polyline points="16 17 21 12 16 7"></polyline><line x1="21" y1="12" x2="9" y2="12"></line></svg>
          <span>Sign Out</span>
        </a>
      </div>

      <div class="mobile-only-cta">
        <a href="book-appointment.html" target="_blank" class="btn btn-champagne">+ Walk-In Booking</a>
      </div>
    </nav>

    <div class="nav-cta">
      <a href="book-appointment.html" class="btn btn-champagne btn-sm" target="_blank" title="Book a walk-in appointment">
        <span>+ Walk-In Booking</span>
      </a>
    </div>
  </div>
</header>

<style>
  /* Admin Nav Dropdown & Layout Rules */
  .admin-nav-dropdown-wrapper {
    position: relative;
    display: inline-flex;
    align-items: center;
  }
  .admin-nav-dropdown-btn {
    background: transparent;
    border: none;
    cursor: pointer;
    display: inline-flex;
    align-items: center;
    gap: 4px;
    font-family: inherit;
    font-size: 0.85rem;
    font-weight: 500;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    padding: 8px 10px;
    color: var(--color-charcoal);
  }
  .admin-nav-dropdown-btn:hover,
  .admin-nav-dropdown-btn.active {
    color: var(--color-champagne-dark);
  }
  .admin-nav-dropdown-content {
    display: none;
    position: absolute;
    top: 100%;
    left: 0;
    min-width: 200px;
    background: #FFFFFF;
    border: 1px solid var(--color-charcoal-border);
    border-radius: 4px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.12);
    padding: 6px 0;
    z-index: 1050;
  }
  .admin-nav-dropdown-wrapper:hover .admin-nav-dropdown-content,
  .admin-nav-dropdown-wrapper:focus-within .admin-nav-dropdown-content {
    display: block;
  }
  .admin-dropdown-item {
    display: block;
    padding: 8px 16px;
    font-size: 0.82rem;
    color: var(--color-charcoal);
    text-decoration: none;
    white-space: nowrap;
    transition: background 0.15s, color 0.15s;
  }
  .admin-dropdown-item:hover,
  .admin-dropdown-item.active {
    background: var(--color-champagne-subtle);
    color: var(--color-champagne-dark);
  }
  .admin-mobile-nav-item {
    display: none;
  }

  /* Desktop Clean Alignment & Overlap Prevention */
  @media (min-width: 1025px) {
    .admin-drawer-footer {
      display: none !important;
    }
    .admin-mobile-header-actions {
      display: none !important;
    }
    .admin-mobile-nav-item {
      display: none !important;
    }
    .admin-nav-links {
      display: flex !important;
      align-items: center !important;
      gap: 4px !important;
    }
    .admin-nav-links .nav-link {
      padding: 6px 10px !important;
      font-size: 0.82rem !important;
      letter-spacing: 0.06em !important;
    }
  }

  /* Mobile/Tablet Drawer Styling */
  @media (max-width: 1024px) {
    .admin-nav-dropdown-wrapper {
      display: none !important;
    }
    .admin-mobile-nav-item {
      display: block !important;
    }
    .admin-drawer-footer {
      display: flex !important;
      flex-direction: column !important;
      gap: 8px !important;
      margin-top: 14px !important;
      padding-top: 12px !important;
      border-top: 1px solid rgba(197, 164, 109, 0.25) !important;
      box-sizing: border-box !important;
      width: 100% !important;
    }
  }
</style>

<script>
  // Mobile nav toggle for admin view
  document.addEventListener('DOMContentLoaded', () => {
    const toggle = document.getElementById('admin-mobile-toggle');
    const nav = document.getElementById('admin-navigation');
    const header = document.querySelector('.site-header');

    if (toggle && nav) {
      const originalParent = nav.parentNode;
      const nextSibling = nav.nextSibling;

      const ensureAdminBodyAttachment = () => {
        if (window.innerWidth <= 1024) {
          if (nav.parentNode !== document.body) {
            document.body.appendChild(nav);
          }
        } else {
          if (nav.parentNode === document.body && originalParent) {
            originalParent.insertBefore(nav, nextSibling);
          }
        }
      };

      ensureAdminBodyAttachment();
      nav.classList.remove('nav-active');
      nav.setAttribute('aria-hidden', 'true');

      let backdrop = document.querySelector('.admin-nav-backdrop');
      if (!backdrop) {
        backdrop = document.createElement('div');
        backdrop.className = 'admin-nav-backdrop nav-backdrop';
        document.body.appendChild(backdrop);
      }

      const updateAdminDrawer = () => {
        ensureAdminBodyAttachment();
      };

      const closeDrawer = () => {
        nav.classList.remove('nav-active');
        nav.setAttribute('aria-hidden', 'true');
        toggle.classList.remove('is-open');
        toggle.setAttribute('aria-expanded', 'false');
        backdrop.classList.remove('is-active');
        document.body.style.overflow = '';
      };

      toggle.addEventListener('click', (e) => {
        e.stopPropagation();
        const willOpen = !nav.classList.contains('nav-active');
        if (willOpen) {
          updateAdminDrawer();
          nav.classList.add('nav-active');
          nav.setAttribute('aria-hidden', 'false');
          toggle.classList.add('is-open');
          toggle.setAttribute('aria-expanded', 'true');
          backdrop.classList.add('is-active');
          document.body.style.overflow = 'hidden';
        } else {
          closeDrawer();
        }
      });

      backdrop.addEventListener('click', closeDrawer);

      document.addEventListener('click', (e) => {
        if (nav.classList.contains('nav-active') && !nav.contains(e.target) && !toggle.contains(e.target)) {
          closeDrawer();
        }
      });

      document.addEventListener('keydown', (e) => {
        if (e.key === 'Escape' && nav.classList.contains('nav-active')) {
          closeDrawer();
        }
      });

      nav.querySelectorAll('.nav-link').forEach(link => {
        link.addEventListener('click', closeDrawer);
      });

      window.addEventListener('resize', () => {
        ensureAdminBodyAttachment();
        if (window.innerWidth > 1024 && nav.classList.contains('nav-active')) {
          closeDrawer();
        }
      });
    }
  });
</script>
