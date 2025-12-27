<?php
// search_produk.php
session_start();
require '../config/database.php';

if (!isset($_SESSION['login'])) {
    die(json_encode(['rows' => '']));
}

$search = isset($_GET['q']) ? mysqli_real_escape_string($conn, $_GET['q']) : '';
$halaman = isset($_GET['halaman']) ? (int)$_GET['halaman'] : 1;
$limit = 10;
$awal = ($halaman - 1) * $limit;

// Query pencarian
if (!empty($search)) {
    $query = "SELECT * FROM produk 
              WHERE nama LIKE '%$search%' 
              OR deskripsi LIKE '%$search%'
              ORDER BY id DESC 
              LIMIT $awal, $limit";
} else {
    $query = "SELECT * FROM produk ORDER BY id DESC LIMIT $awal, $limit";
}

$result = mysqli_query($conn, $query);

$rows = '';
if (mysqli_num_rows($result) > 0) {
    while ($p = mysqli_fetch_assoc($result)) {
        $rows .= '
        <tr class="table-row-hover transition-colors duration-150">
            <td class="px-6 py-4 whitespace-nowrap">
                <div class="flex items-center">
                    <div class="flex-shrink-0 h-10 w-10 bg-gradient-to-r from-blue-100 to-indigo-100 rounded-lg flex items-center justify-center mr-4">
                        <i class="fas fa-box text-blue-600"></i>
                    </div>
                    <div>
                        <div class="text-sm font-medium text-gray-900">' . htmlspecialchars($p['nama']) . '</div>
                        <div class="text-xs text-gray-500 truncate max-w-xs">' . htmlspecialchars(substr($p['deskripsi'], 0, 60)) . (strlen($p['deskripsi']) > 60 ? '...' : '') . '</div>
                    </div>
                </div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
                <div class="text-sm font-bold text-gray-900">Rp ' . number_format($p['harga'], 0, ',', '.') . '</div>
                <div class="text-xs text-gray-500">ID: ' . $p['id'] . '</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
                <div class="relative group">
                    <img src="' . htmlspecialchars($p['gambar']) . '" 
                         alt="' . htmlspecialchars($p['nama']) . '"
                         class="h-16 w-16 object-cover rounded-lg border border-gray-200 shadow-sm"
                         onerror="this.src=\'https://via.placeholder.com/100?text=No+Image\'">
                    <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition-opacity duration-200 rounded-lg flex items-center justify-center">
                        <a href="' . htmlspecialchars($p['gambar']) . '"
                           target="_blank"
                           class="text-white text-sm">
                            <i class="fas fa-expand"></i>
                        </a>
                    </div>
                </div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                <div class="flex space-x-2">
                    <a href="edit.php?id=' . $p['id'] . '"
                       class="inline-flex items-center px-4 py-2 bg-blue-500 hover:bg-blue-700 text-white font-bold rounded transition-colors duration-200">
                        <i class="fas fa-edit mr-2"></i> Edit
                    </a>
                    <a href="hapus.php?id=' . $p['id'] . '"
                       class="inline-flex items-center px-4 py-2 bg-red-500 hover:bg-red-700 text-white font-bold rounded transition-colors duration-200">
                        <i class="fas fa-trash mr-2"></i> Hapus
                    </a>
                </div>
            </td>
        </tr>';
    }
} else {
    $rows .= '
    <tr>
        <td colspan="4" class="px-6 py-12 text-center">
            <div class="flex flex-col items-center justify-center text-gray-500">
                <i class="fas fa-box-open text-4xl mb-4 text-gray-300"></i>
                <p class="text-lg font-medium mb-2">Produk tidak ditemukan</p>
                <p class="text-sm mb-6">Coba kata kunci pencarian lain</p>
            </div>
        </td>
    </tr>';
}

echo json_encode(['rows' => $rows]);
?>