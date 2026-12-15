<?php
require_once '../config/database.php';
if ($_SERVER['REQUEST_METHOD'] !== 'GET') { http_response_code(405); echo json_encode(['message'=>'Method not allowed']); exit; }
$search = trim($_GET['search'] ?? '');
if ($search !== '') {
    $term = "%{$search}%";
    $stmt = $pdo->prepare("SELECT * FROM students WHERE first_name LIKE :term OR last_name LIKE :term OR student_id LIKE :term OR class_name LIKE :term ORDER BY id DESC");
    $stmt->execute([':term'=>$term]);
} else {
    $stmt = $pdo->query('SELECT * FROM students ORDER BY id DESC');
}
echo json_encode(['success'=>true,'data'=>$stmt->fetchAll()]);
