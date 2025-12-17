<?php
session_start();
require_once '../app/koneksi.php';
check_admin();

// Path ke template file
$template_path = __DIR__ . '/template_main_data.xlsx';

// Jika template tidak ada, buat template baru
if (!file_exists($template_path)) {
    require_once '../vendor/autoload.php';
    
    $spreadsheet = new \PhpOffice\PhpSpreadsheet\Spreadsheet();
    $sheet = $spreadsheet->getActiveSheet();
    
    // Set judul sheet
    $sheet->setTitle('Template Main Data');
    
    // Header kolom
    $headers = [
        'NRP',
        'Nama',
        'NIK',
        'Jenis Kelamin',
        'Tempat Lahir',
        'Tanggal Lahir',
        'Pangkat',
        'Korp',
        'Matra',
        'Satuan Baru',
        'Satuan Lama',
        'No KEP Lama',
        'TMT KEP Lama',
        'No Sprint Lama',
        'TMT Sprint Lama',
        'No KEP Baru',
        'TMT KEP Baru',
        'No Sprint Baru',
        'TMT Sprint Baru',
        'Alamat',
        'No HP'
    ];
    
    // Set header di baris pertama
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
        
        // Auto size
        $sheet->getColumnDimension($col)->setAutoSize(true);
        
        $col++;
    }
    
    // Contoh data (baris 2)
    $sheet->setCellValue('A2', '000001');
    $sheet->setCellValue('B2', 'NAMA LENGKAP');
    $sheet->setCellValue('C2', '1234567890123456');
    $sheet->setCellValue('D2', 'L');
    $sheet->setCellValue('E2', 'Jakarta');
    $sheet->setCellValue('F2', '1990-01-01');
    $sheet->setCellValue('G2', '72'); // KODE Pangkat (72 = Lettu)
    $sheet->setCellValue('H2', 'C1'); // KODE Korp
    $sheet->setCellValue('I2', '1'); // KODE Matra (1 = TNI AD)
    $sheet->setCellValue('J2', 'PUSINFOLAHTA TNI');
    $sheet->setCellValue('K2', 'BALOG TNI');
    $sheet->setCellValue('L2', 'KEP-001/2024');
    $sheet->setCellValue('M2', '2024-01-01');
    $sheet->setCellValue('N2', 'SPRINT-001/2024');
    $sheet->setCellValue('O2', '2024-01-15');
    $sheet->setCellValue('P2', 'KEP-002/2024');
    $sheet->setCellValue('Q2', '2024-06-01');
    $sheet->setCellValue('R2', 'SPRINT-002/2024');
    $sheet->setCellValue('S2', '2024-06-15');
    $sheet->setCellValue('T2', 'Jl. Contoh No. 123');
    $sheet->setCellValue('U2', '081234567890');
    
    // Tambah sheet untuk keterangan
    $sheet2 = $spreadsheet->createSheet();
    $sheet2->setTitle('Keterangan');
    
    $keterangan = [
        ['KOLOM', 'KETERANGAN', 'CONTOH'],
        ['NRP', 'NRP personel (max 20 karakter)', '000001 atau 31110316740892'],
        ['Nama', 'Nama lengkap personel', 'JOHN DOE'],
        ['NIK', '16 digit NIK atau kosongkan', '1234567890123456'],
        ['Jenis Kelamin', 'L atau P, atau kosongkan', 'L'],
        ['Tempat Lahir', 'Kota/Kabupaten atau kosongkan', 'Jakarta'],
        ['Tanggal Lahir', 'Format: YYYY-MM-DD atau kosongkan', '1990-01-01'],
        ['Pangkat', 'KODE pangkat (lihat tabel di bawah)', '72'],
        ['Korp', 'KODE korp (lihat tabel di bawah)', 'C1'],
        ['Matra', 'KODE matra: 0/1/2/3 (lihat di bawah)', '1'],
        ['Satuan Baru', 'Nama satuan atau kosongkan', 'PUSINFOLAHTA TNI'],
        ['Satuan Lama', 'Nama satuan lama atau kosongkan', 'BALOG TNI'],
        ['No KEP Lama', 'Nomor KEP atau kosongkan', 'KEP-001/2024'],
        ['TMT KEP Lama', 'Format: YYYY-MM-DD atau kosongkan', '2024-01-01'],
        ['No Sprint Lama', 'Nomor Sprint atau kosongkan', 'SPRINT-001/2024'],
        ['TMT Sprint Lama', 'Format: YYYY-MM-DD atau kosongkan', '2024-01-15'],
        ['No KEP Baru', 'Nomor KEP atau kosongkan', 'KEP-002/2024'],
        ['TMT KEP Baru', 'Format: YYYY-MM-DD atau kosongkan', '2024-06-01'],
        ['No Sprint Baru', 'Nomor Sprint atau kosongkan', 'SPRINT-002/2024'],
        ['TMT Sprint Baru', 'Format: YYYY-MM-DD atau kosongkan', '2024-06-15'],
        ['Alamat', 'Alamat lengkap atau kosongkan', 'Jl. Contoh No. 123'],
        ['No HP', 'Nomor HP atau kosongkan', '081234567890'],
        ['', '', ''],
        ['CATATAN PENTING:', '', ''],
        ['1. Minimal NRP atau Nama harus diisi', '', ''],
        ['2. NRP bisa 6 digit (000001) atau panjang (31110316740892)', '', ''],
        ['3. Kolom lainnya boleh dikosongkan', '', ''],
        ['4. NIK jika diisi harus 16 digit angka', '', ''],
        ['5. Tanggal gunakan format YYYY-MM-DD', '', ''],
        ['6. Jenis Kelamin hanya L atau P', '', ''],
        ['', '', ''],
        ['KODE PANGKAT:', '', ''],
        ['PNS: 11-14 (I/A-I/D), 21-24 (II/A-II/D), 31-34 (III/A-III/D), 41-45 (IV/A-IV/E)', '', ''],
        ['Tamtama: 51-56 (Prada-Kopka)', '', ''],
        ['Bintara: 61-67 (Serda-CAPA)', '', ''],
        ['Perwira: 71-73 (Letda-Kapten), 81-83 (Mayor-Kolonel), 91-93 (Brigjen-Letjen)', '', ''],
        ['', '', ''],
        ['KODE MATRA:', '', ''],
        ['0 = PNS', '', ''],
        ['1 = TNI AD', '', ''],
        ['2 = TNI AL', '', ''],
        ['3 = TNI AU', '', ''],
        ['', '', ''],
        ['KODE KORP: Lihat database tabel korp', '', '']
    ];
    
    $row = 1;
    foreach ($keterangan as $data) {
        $sheet2->setCellValue('A' . $row, $data[0]);
        $sheet2->setCellValue('B' . $row, $data[1]);
        $sheet2->setCellValue('C' . $row, $data[2]);
        
        if ($row == 1) {
            $sheet2->getStyle('A1:C1')->applyFromArray([
                'font' => [
                    'bold' => true,
                    'color' => ['rgb' => 'FFFFFF']
                ],
                'fill' => [
                    'fillType' => \PhpOffice\PhpSpreadsheet\Style\Fill::FILL_SOLID,
                    'startColor' => ['rgb' => '4472C4']
                ]
            ]);
        }
        
        $row++;
    }
    
    $sheet2->getColumnDimension('A')->setWidth(20);
    $sheet2->getColumnDimension('B')->setWidth(50);
    $sheet2->getColumnDimension('C')->setWidth(30);
    
    // Set sheet pertama sebagai active
    $spreadsheet->setActiveSheetIndex(0);
    
    // Save template
    $writer = \PhpOffice\PhpSpreadsheet\IOFactory::createWriter($spreadsheet, 'Xlsx');
    $writer->save($template_path);
}

// Download template
if (file_exists($template_path)) {
    $filename = 'Template_Main_Data_Import.xlsx';
    
    header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    header('Content-Disposition: attachment;filename="' . $filename . '"');
    header('Cache-Control: max-age=0');
    header('Content-Length: ' . filesize($template_path));
    
    readfile($template_path);
    exit;
} else {
    $_SESSION['error'] = "Template file tidak ditemukan!";
    header('Location: main_data.php');
    exit;
}
?>
