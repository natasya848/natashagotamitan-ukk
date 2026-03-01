<?php

namespace App\Controllers;

use App\Models\M_peminjaman;
use App\Models\M_pengembalian;
use CodeIgniter\Controller;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use Dompdf\Dompdf;

class Laporan extends BaseController
{
    protected $peminjaman;
    protected $pengembalian;

    public function __construct()
    {
        $this->peminjaman   = new M_peminjaman();
        $this->pengembalian = new M_pengembalian();
    }

    public function index()
    {
        $data = [
            'title' => 'Laporan Peminjaman & Pengembalian'
        ];

        echo view('header');
        echo view('menu');
        echo view('laporan/index', $data);
        echo view('footer');
    }

    public function peminjaman($format = null)
    {
        $laporan = $this->peminjaman->getPeminjamanWithUser(); 

        if ($format === 'excel') {
            return $this->exportPeminjamanExcel($laporan);
        } elseif ($format === 'pdf') {
            return $this->exportPeminjamanPDF($laporan);
        }

        $data = [
            'title'    => 'Laporan Peminjaman',
            'peminjaman' => $laporan
        ];

        echo view('header');
        echo view('menu');
        echo view('laporan/peminjaman', $data);
        echo view('footer');
    }

    private function exportPeminjamanExcel($data)
    {
        $spreadsheet = new Spreadsheet();
        $sheet = $spreadsheet->getActiveSheet();

        $sheet->setCellValue('A1', 'No');
        $sheet->setCellValue('B1', 'Kode Peminjaman');
        $sheet->setCellValue('C1', 'Nama Peminjam');
        $sheet->setCellValue('D1', 'Tanggal Pinjam');
        $sheet->setCellValue('E1', 'Tanggal Rencana Kembali');
        $sheet->setCellValue('F1', 'Status');
        $sheet->setCellValue('G1', 'Catatan');

        $row = 2;
        foreach ($data as $i => $d) {
            $sheet->setCellValue('A'.$row, $i+1);
            $sheet->setCellValue('B'.$row, $d['kode_peminjaman']);
            $sheet->setCellValue('C'.$row, $d['nama_user'] ?? '-');
            $sheet->setCellValue('D'.$row, $d['tanggal_pinjam']);
            $sheet->setCellValue('E'.$row, $d['tanggal_rencana_kembali']);
            $sheet->setCellValue('F'.$row, $d['status']);
            $sheet->setCellValue('G'.$row, $d['catatan']);
            $row++;
        }

        $writer = new Xlsx($spreadsheet);
        $fileName = 'laporan_peminjaman.xlsx';

        header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        header('Content-Disposition: attachment; filename="'.$fileName.'"');
        $writer->save("php://output");
        exit;
    }

    private function exportPeminjamanPDF($data)
    {
        $dompdf = new Dompdf();
        $html = view('laporan/peminjaman_pdf', ['peminjaman' => $data]);
        $dompdf->loadHtml($html);
        $dompdf->setPaper('A4', 'landscape');
        $dompdf->render();
        $dompdf->stream("laporan_peminjaman.pdf", ["Attachment" => true]);
        exit;
    }

    public function pengembalian($format = null)
    {
        $laporan = $this->pengembalian->getPengembalianWithPeminjaman();

        if ($format === 'excel') {
            return $this->exportPengembalianExcel($laporan);
        } elseif ($format === 'pdf') {
            return $this->exportPengembalianPDF($laporan);
        }

        $data = [
            'title' => 'Laporan Pengembalian',
            'pengembalian' => $laporan
        ];

        echo view('header');
        echo view('menu');
        echo view('laporan/pengembalian', $data);
        echo view('footer');
    }

    private function exportPengembalianExcel($data)
    {
        $spreadsheet = new Spreadsheet();
        $sheet = $spreadsheet->getActiveSheet();

        $sheet->setCellValue('A1', 'No');
        $sheet->setCellValue('B1', 'Kode Peminjaman');
        $sheet->setCellValue('C1', 'Nama Peminjam');
        $sheet->setCellValue('D1', 'Tanggal Kembali');
        $sheet->setCellValue('E1', 'Kondisi');
        $sheet->setCellValue('F1', 'Petugas');
        $sheet->setCellValue('G1', 'Status Verifikasi');
        $sheet->setCellValue('H1', 'Catatan');

        $row = 2;
        foreach ($data as $i => $d) {
            $sheet->setCellValue('A'.$row, $i+1);
            $sheet->setCellValue('B'.$row, $d['kode_peminjaman']);
            $sheet->setCellValue('C'.$row, $d['nama_user'] ?? '-');
            $sheet->setCellValue('D'.$row, $d['tanggal_kembali']);
            $sheet->setCellValue('E'.$row, $d['kondisi_saat_kembali']);
            $sheet->setCellValue('F'.$row, $d['petugas'] ?? '-');
            $sheet->setCellValue('G'.$row, $d['status_verifikasi']);
            $sheet->setCellValue('H'.$row, $d['catatan']);
            $row++;
        }

        $writer = new Xlsx($spreadsheet);
        $fileName = 'laporan_pengembalian.xlsx';

        header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        header('Content-Disposition: attachment; filename="'.$fileName.'"');
        $writer->save("php://output");
        exit;
    }

    private function exportPengembalianPDF($data)
    {
        $dompdf = new Dompdf();
        $html = view('laporan/pengembalian_pdf', ['pengembalian' => $data]);
        $dompdf->loadHtml($html);
        $dompdf->setPaper('A4', 'landscape');
        $dompdf->render();
        $dompdf->stream("laporan_pengembalian.pdf", ["Attachment" => true]);
        exit;
    }
}