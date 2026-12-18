<?php $pageTitle = $pageTitle ?? 'DriveNow | Car Rental'; ?>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title><?=e($pageTitle)?></title><link rel="stylesheet" href="<?= isset($adminPage) ? '../assets/style.css' : 'assets/style.css' ?>"></head><body>
<header class="topbar"><a class="brand" href="<?= isset($adminPage) ? '../index.php' : 'index.php' ?>"><span class="brand-mark">D</span> DriveNow</a><nav>
<?php if (isset($adminPage)): ?>
<a href="index.php">Dashboard</a><a href="cars.php">Cars</a><a href="offices.php">Offices</a><a href="customers.php">Customers</a><a href="reservations.php">Reservations</a><a href="payments.php">Payments</a><a href="reports.php">Reports</a><a href="../logout.php">Logout</a>
<?php else: ?>
<a href="cars.php">Cars</a><a href="admin_login.php">Staff</a><?php if (customer_logged_in()): ?><a href="my_reservations.php">My bookings</a><a href="logout.php">Logout</a><?php else: ?><a href="login.php">Login</a><a class="nav-cta" href="register.php">Create account</a><?php endif; ?><?php if (admin_logged_in()): ?><a href="admin/index.php">Admin</a><?php endif; ?>
<?php endif; ?></nav></header><main class="container">
<?php if (!empty($_SESSION['flash'])): [$msg,$kind] = $_SESSION['flash']; unset($_SESSION['flash']); ?><div class="alert <?=e($kind)?>"><?=e($msg)?></div><?php endif; ?>
