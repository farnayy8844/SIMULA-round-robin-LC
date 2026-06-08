$url = "http://localhost:8080/api/stok"

Clear-Host

Write-Host "============================================" -ForegroundColor Cyan
Write-Host " MONITORING STOK GUDANG" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

try {
    for ($i = 1; $i -le 10; $i++) {
        Start-Sleep -Milliseconds 500

        $raw = curl.exe -s $url

        if ([string]::IsNullOrWhiteSpace($raw)) {
            Write-Host "Pengecekan ke-$i gagal: response kosong" -ForegroundColor Red
            Write-Host "--------------------------------------------"
            continue
        }

        $response = $raw | ConvertFrom-Json

        Write-Host "Pengecekan ke-$i" -ForegroundColor Yellow
        Write-Host "Kode Barang    : $($response.kode_barang)"
        Write-Host "Nama Barang    : $($response.nama_barang)"
        Write-Host "Jumlah Stok    : $($response.stok)"
        Write-Host "Status Stok    : $($response.status)"
        Write-Host "--------------------------------------------"
    }

    Write-Host ""
    Write-Host "Monitoring stok selesai." -ForegroundColor Green
}
catch {
    Write-Host "Terjadi error saat monitoring." -ForegroundColor Red
    Write-Host $_.Exception.Message
}
