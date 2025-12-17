<?php
session_start();
require_once '../app/koneksi.php';
check_admin();

require_once '../vendor/autoload.php';

// Get filter parameters
$where_clause = "WHERE 1=1";
$search = isset($_GET['search']) ? clean_input($_GET['search']) : '';
$matra_filter = isset($_GET['matra']) ? clean_input($_GET['matra']) : '';

if (!empty($search)) {
    $search_sql = escape_string($search);
    $where_clause .= " AND (md.nrp LIKE '%$search_sql%' OR md.nama LIKE '%$search_sql%' OR pkt.sebutan LIKE '%$search_sql%')";
}

if (!empty($matra_filter)) {
    $where_clause .= " AND md.matra = '" . escape_string($matra_filter) . "'";
}

// Query untuk export
$query_export = "SELECT 
    md.nrp, md.nama, md.nik, 
    g.gender, 
    md.tempat_lahir, md.tanggal_lahir,
    pkt.sebutan as pangkat_sebutan, 
    k.SEBUTAN as korp_sebutan, 
    m.Nama as matra_nama, 
    s.nama_satker, 
    md.satker_lama,
    md.no_kep_lama, md.tmt_kep_lama, md.no_sprint_lama, md.tmt_sprint_lama,
    md.no_kep, md.tmt_kep, md.no_sprint, md.tmt_sprint,
    md.alamat, md.no_hp
FROM main_data md
LEFT JOIN gender g ON md.kd_gender = g.kd_gender
LEFT JOIN pangkat pkt ON md.pangkat = pkt.kd_pkt
LEFT JOIN korp k ON md.korp = k.KORPSID
LEFT JOIN matra m ON md.matra = m.MTR
LEFT JOIN satker s ON md.kd_satker = s.kd_satker
$where_clause
ORDER BY md.nama ASC";

$result_export = mysqli_query($conn, $query_export);

$spreadsheet = new \PhpOffice\PhpSpreadsheet\Spreadsheet();
$sheet = $spreadsheet->getActiveSheet();

// Set judul sheet
$sheet->setTitle('Main Data Personel');

// Header dengan style
$headers = [
    'NRP', 'Nama', 'NIK', 'Jenis Kelamin', 'Tempat Lahir', 'Tanggal Lahir', 
    'Pangkat', 'Korp', 'Matra', 'Satuan Baru', 'Satuan Lama',
    'No KEP Lama', 'TMT KEP Lama', 'No Sprint Lama', 'TMT Sprint Lama',
    'No KEP Baru', 'TMT KEP Baru', 'No Sprint Baru', 'TMT Sprint Baru',
    'Alamat', 'No HP'
];

$col = 'A';
foreach ($headers as $header) {
    $sheet->setCellValue($col . '1', $header);
    
    // Style header
    $sheet->getStyle($col . '1')->applyFromArray([
        'font' => [
            'bold' => true,
            'color' => ['rgb' => 'FFFFFF'],
            'size' => 12
        ],
        'fill' => [
            'fillType' => \PhpOffice\PhpSpreadsheet\Style\Fill::FILL_SOLID,
            'startColor' => ['rgb' => '4472C4']
        ],
        'alignment' => [
            'horizontal' => \PhpOffice\PhpSpreadsheet\Style\Alignment::HORIZONTAL_CENTER,
            'vertical' => \PhpOffice\PhpSpreadsheet\Style\Alignment::VERTICAL_CENTER
        ]
    ]);
    
    $col++;
}

// Data
$row_num = 2;
while ($row = mysqli_fetch_assoc($result_export)) {
    $sheet->setCellValue('A' . $row_num, $row['nrp']);
    $sheet->setCellValue('B' . $row_num, $row['nama']);
    $sheet->setCellValue('C' . $row_num, $row['nik']);
    $sheet->setCellValue('D' . $row_num, $row['gender'] ?? '-');
    $sheet->setCellValue('E' . $row_num, $row['tempat_lahir']);
    $sheet->setCellValue('F' . $row_num, $row['tanggal_lahir'] ? date('d/m/Y', strtotime($row['tanggal_lahir'])) : '-');
    $sheet->setCellValue('G' . $row_num, $row['pangkat_sebutan'] ?? '-');
    $sheet->setCellValue('H' . $row_num, $row['korp_sebutan'] ?? '-');
    $sheet->setCellValue('I' . $row_num, $row['matra_nama'] ?? '-');
    $sheet->setCellValue('J' . $row_num, $row['nama_satker'] ?? '-');
    $sheet->setCellValue('K' . $row_num, $row['satker_lama'] ?? '-');
    $sheet->setCellValue('L' . $row_num, $row['no_kep_lama'] ?? '-');
    $sheet->setCellValue('M' . $row_num, $row['tmt_kep_lama'] ? date('d/m/Y', strtotime($row['tmt_kep_lama'])) : '-');
    $sheet->setCellValue('N' . $row_num, $row['no_sprint_lama'] ?? '-');
    $sheet->setCellValue('O' . $row_num, $row['tmt_sprint_lama'] ? date('d/m/Y', strtotime($row['tmt_sprint_lama'])) : '-');
    $sheet->setCellValue('P' . $row_num, $row['no_kep'] ?? '-');
    $sheet->setCellValue('Q' . $row_num, $row['tmt_kep'] ? date('d/m/Y', strtotime($row['tmt_kep'])) : '-');
    $sheet->setCellValue('R' . $row_num, $row['no_sprint'] ?? '-');
    $sheet->setCellValue('S' . $row_num, $row['tmt_sprint'] ? date('d/m/Y', strtotime($row['tmt_sprint'])) : '-');
    $sheet->setCellValue('T' . $row_num, $row['alamat'] ?? '-');
    $sheet->setCellValue('U' . $row_num, $row['no_hp'] ?? '-');
    
    // Zebra striping
    if ($row_num % 2 == 0) {
        $sheet->getStyle('A' . $row_num . ':U' . $row_num)->applyFromArray([
            'fill' => [
                'fillType' => \PhpOffice\PhpSpreadsheet\Style\Fill::FILL_SOLID,
                'startColor' => ['rgb' => 'F2F2F2']
            ]
        ]);
    }
    
    $row_num++;
}

// Auto size columns
foreach (range('A', 'U') as $col) {
    $sheet->getColumnDimension($col)->setAutoSize(true);
}

// Freeze first row
$sheet->freezePane('A2');

// Set border untuk semua data
$styleArray = [
    'borders' => [
        'allBorders' => [
            'borderStyle' => \PhpOffice\PhpSpreadsheet\Style\Border::BORDER_THIN,
            'color' => ['rgb' => '000000'],
        ],
    ],
];
$sheet->getStyle('A1:U' . ($row_num - 1))->applyFromArray($styleArray);

$filename = 'Main_Data_Export_' . date('Y-m-d_His') . '.xlsx';

// Log export activity
catat_log($_SESSION['user_id'], 'EXPORT MAIN DATA', "Admin export main data ke Excel: $filename");

header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
header('Content-Disposition: attachment;filename="' . $filename . '"');
header('Cache-Control: max-age=0');

$writer = \PhpOffice\PhpSpreadsheet\IOFactory::createWriter($spreadsheet, 'Xlsx');
$writer->save('php://output');
exit;
?>
