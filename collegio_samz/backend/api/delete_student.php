<?php
require_once '../config/database.php';
if ($_SERVER['REQUEST_METHOD'] !== 'DELETE') { http_response_code(405); echo json_encode(['message'=>'Method not allowed']); exit; }
$id = (int)($_GET['id'] ?? 0);
if ($id < 1) { http_response_code(400); echo json_encode(['message'=>'Student ID is required']); exit; }
$stmt = $pdo->prepare('DELETE FROM students WHERE id=?'); $stmt->execute([$id]);
if ($stmt->rowCount() === 0) { http_response_code(404); echo json_encode(['message'=>'Student not found']); exit; }
echo json_encode(['success'=>true,'message'=>'Student deleted successfully']);
