<?php
session_start();
require_once '../app/koneksi.php';
check_admin();

$success = '';
$error = '';

if (isset($_SESSION['success'])) {
    $success = $_SESSION['success'];
    unset($_SESSION['success']);
}
if (isset($_SESSION['error'])) {
    $error = $_SESSION['error'];
    unset($_SESSION['error']);
}

// --- Handle Import Excel ---
if (isset($_POST['import_excel']) && isset($_FILES['excel_file'])) {
    if (!extension_loaded('zip')) {
        $error = "Gagal Import: Ekstensi PHP 'zip' belum aktif.";
    } else {
        require_once '../vendor/autoload.php'; 
        
        $file = $_FILES['excel_file'];
        $allowed_ext = ['xlsx', 'xls'];
        $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
        
        if (in_array($ext, $allowed_ext)) {
            try {
                $spreadsheet = \PhpOffice\PhpSpreadsheet\IOFactory::load($file['tmp_name']);
                $worksheet = $spreadsheet->getActiveSheet();
                $rows = $worksheet->toArray();
                
                // --- 1. AMBIL DATA MASTER (Untuk Validasi) ---
                // Agar tidak error Foreign Key, kita harus pastikan kodenya ada di DB
                
                // Master Satker
                $map_satker = [];
                $q_s = mysqli_query($conn, "SELECT kd_satker, nama_satker FROM satker");
                while($s = mysqli_fetch_assoc($q_s)) { 
                    $map_satker[strtoupper(trim($s['nama_satker']))] = $s['kd_satker']; 
                }

                // Master Korp (Simpan ID valid dalam array)
                $valid_korp = [];
                $q_k = mysqli_query($conn, "SELECT KORPSID FROM korp");
                while($k = mysqli_fetch_assoc($q_k)) { $valid_korp[] = strtoupper(trim($k['KORPSID'])); }

                // Master Pangkat
                $valid_pangkat = [];
                $q_p = mysqli_query($conn, "SELECT kd_pkt FROM pangkat");
                while($p = mysqli_fetch_assoc($q_p)) { $valid_pangkat[] = strtoupper(trim($p['kd_pkt'])); }

                // Master Matra
                $valid_matra = [];
                $q_m = mysqli_query($conn, "SELECT MTR FROM matra");
                while($m = mysqli_fetch_assoc($q_m)) { $valid_matra[] = strtoupper(trim($m['MTR'])); }


                $imported = 0;
                $failed = 0;
                $users_created = 0;
                $personel_created = 0;
                $error_details = ""; 
                
                // Prepared Statements
                $stmt_check = mysqli_prepare($conn, "SELECT id FROM main_data WHERE nrp = ?");
                
                $sql_update = "UPDATE main_data SET 
                    nama=?, nik=?, kd_gender=?, tempat_lahir=?, tanggal_lahir=?, 
                    pangkat=?, korp=?, matra=?, kd_satker=?, satker_lama=?,
                    no_kep_lama=?, tmt_kep_lama=?, no_sprint_lama=?, tmt_sprint_lama=?,
                    no_kep=?, tmt_kep=?, no_sprint=?, tmt_sprint=?, 
                    alamat=?, no_hp=?
                    WHERE id=?";
                $stmt_update = mysqli_prepare($conn, $sql_update);
                
                $sql_insert = "INSERT INTO main_data (
                    nrp, nama, nik, kd_gender, tempat_lahir, tanggal_lahir, 
                    pangkat, korp, matra, kd_satker, satker_lama,
                    no_kep_lama, tmt_kep_lama, no_sprint_lama, tmt_sprint_lama,
                    no_kep, tmt_kep, no_sprint, tmt_sprint,
                    alamat, no_hp
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                $stmt_insert = mysqli_prepare($conn, $sql_insert);

                $stmt_check_user = mysqli_prepare($conn, "SELECT id FROM users WHERE nrp = ?");
                $stmt_insert_user = mysqli_prepare($conn, "INSERT INTO users (nrp, password, role) VALUES (?, ?, ?)");

                $stmt_check_personel = mysqli_prepare($conn, "SELECT id FROM personel WHERE nrp = ?");
                $sql_insert_personel = "INSERT INTO personel (
                    nrp, nama, nik, kd_gender, tempat_lahir, tanggal_lahir, 
                    pangkat, korp, matra, kd_satker, satker_lama,
                    no_kep_lama, tmt_kep_lama, no_sprint_lama, tmt_sprint_lama,
                    no_kep, tmt_kep, no_sprint, tmt_sprint,
                    alamat, no_hp
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                $stmt_insert_personel = mysqli_prepare($conn, $sql_insert_personel);

                // Helper Functions
                function parseExcelDate($val) {
                    if (empty($val)) return null; 
                    try {
                        if (is_numeric($val)) {
                            return \PhpOffice\PhpSpreadsheet\Shared\Date::excelToDateTimeObject($val)->format('Y-m-d');
                        }
                        $ts = strtotime($val);
                        return $ts ? date('Y-m-d', $ts) : null;
                    } catch (Exception $e) { return null; }
                }

                function safeText($val) {
                    $val = clean_input($val);
                    return (!empty($val)) ? $val : null;
                }

                for ($i = 1; $i < count($rows); $i++) {
                    $row = $rows[$i];
                    if (empty($row[0]) && empty($row[1])) continue; 

                    try {
                        // --- 2. Pembersihan & Validasi Data ---
                        $nrp = isset($row[0]) ? clean_input($row[0]) : null;
                        
                        if (empty($nrp)) {
                            $failed++;
                            $error_details .= "Baris " . ($i+1) . ": NRP Kosong (Dilewati)<br>";
                            continue; 
                        }

                        $nama = safeText($row[1]);
                        if (empty($nama)) $nama = $nrp;

                        if (strlen($nrp) > 20) throw new Exception("NRP terlalu panjang");

                        $nik = isset($row[2]) ? clean_input($row[2]) : null;
                        if ($nik !== null && (strlen($nik) !== 16 || !ctype_digit($nik))) $nik = null;

                        $gender_input = isset($row[3]) && !empty($row[3]) ? strtoupper(clean_input($row[3])) : '';
                        $kd_gender = ($gender_input == 'L' || $gender_input == 'LAKI-LAKI') ? 'L' : (($gender_input == 'P' || $gender_input == 'PEREMPUAN') ? 'P' : null);

                        $tempat_lahir = safeText($row[4] ?? null);
                        $tanggal_lahir = parseExcelDate($row[5] ?? null);
                        
                        // --- VALIDASI MASTER DATA (PENTING AGAR TIDAK ERROR FK) ---
                        // Cek Pangkat
                        $pangkat_raw = isset($row[6]) ? strtoupper(clean_input($row[6])) : null;
                        $pangkat = (in_array($pangkat_raw, $valid_pangkat)) ? $pangkat_raw : null;

                        // Cek Korp
                        $korp_raw = isset($row[7]) ? strtoupper(clean_input($row[7])) : null;
                        $korp = (in_array($korp_raw, $valid_korp)) ? $korp_raw : null;

                        // Cek Matra
                        $matra_raw = isset($row[8]) ? strtoupper(clean_input($row[8])) : null;
                        $matra = (in_array($matra_raw, $valid_matra)) ? $matra_raw : null;
                        
                        // Cek Satker
                        $satker_raw = isset($row[9]) ? strtoupper(clean_input($row[9])) : '';
                        $kd_satker = isset($map_satker[$satker_raw]) ? $map_satker[$satker_raw] : null;

                        $satker_lama = safeText($row[10] ?? null);
                        $no_kep_lama = safeText($row[11] ?? null);
                        $tmt_kep_lama = parseExcelDate($row[12] ?? null);
                        $no_sprint_lama = safeText($row[13] ?? null);
                        $tmt_sprint_lama = parseExcelDate($row[14] ?? null);
                        $no_kep = safeText($row[15] ?? null);
                        $tmt_kep = parseExcelDate($row[16] ?? null);
                        $no_sprint = safeText($row[17] ?? null);
                        $tmt_sprint = parseExcelDate($row[18] ?? null);
                        $alamat = safeText($row[19] ?? null);
                        $no_hp = safeText($row[20] ?? null);

                        // --- 3. Create User Login ---
                        if ($nrp) {
                            mysqli_stmt_bind_param($stmt_check_user, "s", $nrp);
                            mysqli_stmt_execute($stmt_check_user);
                            $res_u = mysqli_stmt_get_result($stmt_check_user);
                            
                            if (mysqli_num_rows($res_u) == 0) {
                                $default_pass = password_hash("123456", PASSWORD_DEFAULT);
                                $default_role = 'user';
                                mysqli_stmt_bind_param($stmt_insert_user, "sss", $nrp, $default_pass, $default_role);
                                if(mysqli_stmt_execute($stmt_insert_user)) {
                                    $users_created++;
                                }
                            }
                        }

                        // --- 4. Insert Personel ---
                        if ($nrp) {
                            mysqli_stmt_bind_param($stmt_check_personel, "s", $nrp);
                            mysqli_stmt_execute($stmt_check_personel);
                            $res_p = mysqli_stmt_get_result($stmt_check_personel);

                            if (mysqli_num_rows($res_p) == 0) {
                                mysqli_stmt_bind_param($stmt_insert_personel, "sssssssssssssssssssss", 
                                    $nrp, $nama, $nik, $kd_gender, $tempat_lahir, $tanggal_lahir, 
                                    $pangkat, $korp, $matra, $kd_satker, $satker_lama,
                                    $no_kep_lama, $tmt_kep_lama, $no_sprint_lama, $tmt_sprint_lama,
                                    $no_kep, $tmt_kep, $no_sprint, $tmt_sprint,
                                    $alamat, $no_hp
                                );
                                if(mysqli_stmt_execute($stmt_insert_personel)) {
                                    $personel_created++;
                                }
                            }
                        }

                        // --- 5. Insert/Update Main Data ---
                        mysqli_stmt_bind_param($stmt_check, "s", $nrp);
                        mysqli_stmt_execute($stmt_check);
                        $res_check = mysqli_stmt_get_result($stmt_check);
                        $existing = mysqli_fetch_assoc($res_check);

                        if ($existing) {
                            $id = $existing['id'];
                            mysqli_stmt_bind_param($stmt_update, "ssssssssssssssssssssi", 
                                $nama, $nik, $kd_gender, $tempat_lahir, $tanggal_lahir, 
                                $pangkat, $korp, $matra, $kd_satker, $satker_lama,
                                $no_kep_lama, $tmt_kep_lama, $no_sprint_lama, $tmt_sprint_lama,
                                $no_kep, $tmt_kep, $no_sprint, $tmt_sprint, 
                                $alamat, $no_hp, $id
                            );
                            mysqli_stmt_execute($stmt_update);
                        } else {
                            mysqli_stmt_bind_param($stmt_insert, "sssssssssssssssssssss", 
                                $nrp, $nama, $nik, $kd_gender, $tempat_lahir, $tanggal_lahir, 
                                $pangkat, $korp, $matra, $kd_satker, $satker_lama,
                                $no_kep_lama, $tmt_kep_lama, $no_sprint_lama, $tmt_sprint_lama,
                                $no_kep, $tmt_kep, $no_sprint, $tmt_sprint,
                                $alamat, $no_hp
                            );
                            mysqli_stmt_execute($stmt_insert);
                        }
                        $imported++;

                    } catch (Exception $e) {
                        $failed++;
                        $error_details .= "Baris " . ($i+1) . " (NRP " . ($nrp ?? '?') . "): " . $e->getMessage() . "<br>";
                    } catch (mysqli_sql_exception $e) {
                        $failed++;
                        $error_details .= "Baris " . ($i+1) . " (NRP " . ($nrp ?? '?') . "): " . $e->getMessage() . "<br>";
                    }
                }
                
                $success = "Import Selesai: $imported data diproses.";
                if ($users_created > 0) $success .= " ($users_created User Login baru dibuat).";
                if ($personel_created > 0) $success .= " ($personel_created Data Personel baru ditambahkan).";
                
                if ($failed > 0) $error = "<strong>Ada $failed data dilewati/gagal:</strong><br>" . $error_details;
                
                catat_log($_SESSION['user_id'], 'IMPORT MAIN DATA', "Admin import excel main_data: $imported sukses. Failed: $failed");
            } catch (Exception $e) {
                $error = "Gagal membaca file Excel: " . $e->getMessage();
            }
        } else {
            $error = "Format file harus .xlsx atau .xls";
        }
    }
}

// --- FILTER & PAGINATION ---
$where_clause = "WHERE 1=1";
$join_clause = "";
$search = '';
$limit_options = [5, 25, 50];
$limit = 5; 

if (isset($_GET['limit']) && in_array($_GET['limit'], $limit_options)) $limit = (int)$_GET['limit'];

if (isset($_GET['search']) && !empty($_GET['search'])) {
    $search = clean_input($_GET['search']);
    $search_sql = escape_string($search);
    $where_clause .= " AND (md.nrp LIKE '%$search_sql%' OR md.nama LIKE '%$search_sql%' OR pkt.sebutan LIKE '%$search_sql%')";
}
// Filter Matra
$matra_filter = '';
if (isset($_GET['matra']) && !empty($_GET['matra'])) {
    $matra_filter = clean_input($_GET['matra']);
    $where_clause .= " AND md.matra = '" . escape_string($matra_filter) . "'";
}

$query_total = "SELECT COUNT(DISTINCT md.id) as total FROM main_data md LEFT JOIN pangkat pkt ON md.pangkat = pkt.kd_pkt $where_clause";
$result_total = mysqli_query($conn, $query_total);
$total_personel_found = mysqli_fetch_assoc($result_total)['total'];

// Query tampil data
$query = "SELECT md.*, 
    g.gender, 
    k.SEBUTAN as korp_sebutan, 
    pkt.sebutan as pangkat_sebutan, 
    m.Nama as matra_nama, 
    s.nama_satker 
    FROM main_data md 
    LEFT JOIN gender g ON md.kd_gender = g.kd_gender 
    LEFT JOIN korp k ON md.korp = k.KORPSID 
    LEFT JOIN pangkat pkt ON md.pangkat = pkt.kd_pkt 
    LEFT JOIN matra m ON md.matra = m.MTR 
    LEFT JOIN satker s ON md.kd_satker = s.kd_satker 
    $where_clause 
    ORDER BY md.id DESC LIMIT $limit";
$result = mysqli_query($conn, $query);
$total_personel_showing = mysqli_num_rows($result);

// Ambil list matra untuk filter dropdown
$matra_options = [];
$q_m = mysqli_query($conn, "SELECT * FROM matra");
while($row_m = mysqli_fetch_assoc($q_m)) {
    $matra_options[] = $row_m;
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Main Data Personel - KORPRAPORT</title>
    <link rel="stylesheet" href="../assets/css/masterpersonel.css">
    <style>
        .btn-download { background: #28a745; color: white; padding: 6px 12px; font-size: 12px; border: none; border-radius: 4px; cursor: pointer; text-decoration: none; transition: all 0.3s; display: inline-block; margin-top: 4px; }
        .btn-download:hover { background: #218838; }
        .alert-error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; padding: 15px; border-radius: 5px; margin-bottom: 20px; font-size: 14px; }
        th, td { white-space: nowrap; }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-header">
            <h2>KORPRAPORT</h2>
            <p>Admin Panel</p>
        </div>
        <ul class="sidebar-menu">
            <li><a href="dashboard.php"><span>📊</span> Dashboard</a></li>
            <li><a href="masterpersonel.php"><span>👥</span> Master Data Personel</a></li>
            <li><a href="main_data.php" class="active"><span>📁</span> Main Data</a></li>
            <li><a href="adduser.php"><span>➕</span> Tambah User</a></li>
            <li><a href="historylog.php"><span>📋</span> History Log</a></li>
            <li><a href="../auth/logout.php"><span>🚪</span> Logout</a></li>
        </ul>
    </div>
    
    <div class="main-content">
        <div class="top-bar">
            <h1>Main Data Personel</h1>
            <div class="user-info">
                <span>Menampilkan <strong><?php echo $total_personel_showing; ?></strong> dari <strong><?php echo $total_personel_found; ?></strong> data ditemukan</span>
            </div>
        </div>
        
        <?php if ($success): ?>
            <div class="alert alert-success"><?php echo $success; ?></div>
        <?php endif; ?>
        
        <?php if ($error): ?>
            <div class="alert alert-error"><?php echo $error; ?></div>
        <?php endif; ?>
        
        <div class="card">
            <div class="card-header">
                <div class="header-actions">
                    <button class="btn btn-success" onclick="document.getElementById('importModal').style.display='block'">
                        📥 Import Excel
                    </button>
                    <a href="export_main_data.php?<?php echo $filter_params ?? ''; ?>" class="btn btn-primary">📤 Export (Excel)</a>
                </div>
            </div>
            
            <div class="filter-section">
                <form method="GET" action="" class="filter-form">
                    <div class="filter-group">
                        <label>Cari (NRP, Nama, Pangkat)</label>
                        <input type="text" name="search" placeholder="Cari..." value="<?php echo htmlspecialchars($search); ?>">
                    </div>
                    <div class="filter-group">
                        <label>Filter Matra:</label>
                        <select name="matra">
                            <option value="">Semua Matra</option>
                            <?php foreach ($matra_options as $matra): ?>
                                <option value="<?php echo $matra['MTR']; ?>" <?php echo $matra_filter == $matra['MTR'] ? 'selected' : ''; ?>>
                                    <?php echo $matra['Nama']; ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label>Tampilkan:</label>
                        <select name="limit" onchange="this.form.submit()">
                            <option value="5" <?php echo $limit == 5 ? 'selected' : ''; ?>>5</option>
                            <option value="25" <?php echo $limit == 25 ? 'selected' : ''; ?>>25</option>
                            <option value="50" <?php echo $limit == 50 ? 'selected' : ''; ?>>50</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-search">🔍 Filter</button>
                    <a href="main_data.php" class="btn btn-reset">🔄 Reset</a>
                </form>
            </div>
            
            <div class="table-container">
                <table id="personelTable">
                    <thead>
                        <tr>
                            <th>No</th>
                            <th>Nama</th>
                            <th>NRP</th>
                            <th>Pangkat</th>
                            <th>Korp</th>
                            <th>Matra</th>
                            <th>Jenis Kelamin</th>
                            <th>Tempat Lahir</th>
                            <th>Tanggal Lahir</th>
                            <th>Satuan Lama</th>
                            <th>No KEP Lama</th>
                            <th>TMT KEP Lama</th>
                            <th>No Sprint Lama</th>
                            <th>TMT Sprint Lama</th>
                            <th>Satuan Baru</th>
                            <th>No KEP Baru</th>
                            <th>TMT KEP Baru</th>
                            <th>No Sprint Baru</th>
                            <th>TMT Sprint Baru</th>
                            <th>Alamat</th>
                            <th>No HP</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php 
                        $no = 1;
                        while ($row = mysqli_fetch_assoc($result)): 
                        ?>
                        <tr>
                            <td><?php echo $no++; ?></td>
                            <td><?php echo htmlspecialchars($row['nama']); ?></td>
                            <td><?php echo htmlspecialchars($row['nrp']); ?></td>
                            <td><?php echo htmlspecialchars($row['pangkat_sebutan'] ?? $row['pangkat'] ?? '-'); ?></td>
                            <td><?php echo htmlspecialchars($row['korp_sebutan'] ?? $row['korp'] ?? '-'); ?></td>
                            <td><?php echo htmlspecialchars($row['matra_nama'] ?? $row['matra'] ?? '-'); ?></td>
                            <td><?php echo htmlspecialchars($row['gender'] ?? $row['kd_gender'] ?? '-'); ?></td>
                            <td><?php echo htmlspecialchars($row['tempat_lahir'] ?? '-'); ?></td>
                            <td><?php echo $row['tanggal_lahir'] ? date('d/m/Y', strtotime($row['tanggal_lahir'])) : '-'; ?></td>
                            <td><?php echo htmlspecialchars($row['satker_lama'] ?? '-'); ?></td>
                            <td><?php echo htmlspecialchars($row['no_kep_lama'] ?? '-'); ?></td>
                            <td><?php echo $row['tmt_kep_lama'] ? date('d/m/Y', strtotime($row['tmt_kep_lama'])) : '-'; ?></td>
                            <td><?php echo htmlspecialchars($row['no_sprint_lama'] ?? '-'); ?></td>
                            <td><?php echo $row['tmt_sprint_lama'] ? date('d/m/Y', strtotime($row['tmt_sprint_lama'])) : '-'; ?></td>
                            <td><?php echo htmlspecialchars($row['nama_satker'] ?? '-'); ?></td>
                            <td><?php echo htmlspecialchars($row['no_kep'] ?? '-'); ?></td>
                            <td><?php echo $row['tmt_kep'] ? date('d/m/Y', strtotime($row['tmt_kep'])) : '-'; ?></td>
                            <td><?php echo htmlspecialchars($row['no_sprint'] ?? '-'); ?></td>
                            <td><?php echo $row['tmt_sprint'] ? date('d/m/Y', strtotime($row['tmt_sprint'])) : '-'; ?></td>
                            <td><?php echo htmlspecialchars($row['alamat'] ?? '-'); ?></td>
                            <td><?php echo htmlspecialchars($row['no_hp'] ?? '-'); ?></td>
                        </tr>
                        <?php endwhile; ?>
                        
                        <?php if ($total_personel_showing == 0): ?>
                        <tr>
                            <td colspan="21" style="text-align: center; padding: 30px; color: #999;">Tidak ada data yang ditemukan</td>
                        </tr>
                        <?php endif; ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <div id="importModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="document.getElementById('importModal').style.display='none'">&times;</span>
            <h2>Import Data dari Excel</h2>
            <p>Pastikan format kolom sesuai dengan template yang telah disediakan.</p>
            <form method="POST" enctype="multipart/form-data">
                <div class="form-group">
                    <label>Pilih File Excel (.xlsx atau .xls)</label>
                    <input type="file" name="excel_file" accept=".xlsx,.xls" required>
                </div>
                <button type="submit" name="import_excel" class="btn btn-primary">Upload & Import</button>
            </form>
            <div style="margin-top: 15px;">
                <a href="download_template_main.php" class="btn btn-secondary">📥 Download Template</a>
            </div>
        </div>
    </div>
    
    <script>
        window.onclick = function(event) {
            const modal = document.getElementById('importModal');
            if (event.target == modal) {
                modal.style.display = "none";
            }
        }
    </script>
</body>
</html>