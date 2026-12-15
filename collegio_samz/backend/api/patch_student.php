<?php
require_once '../config/database.php';
if ($_SERVER['REQUEST_METHOD'] !== 'PATCH') { http_response_code(405); echo json_encode(['message'=>'Method not allowed']); exit; }
$id = (int)($_GET['id'] ?? 0); $data = json_decode(file_get_contents('php://input'), true);
$allowed = ['student_id','first_name','last_name','gender','date_of_birth','email','phone','class_name','academic_year'];
$sets=[]; $params=[':id'=>$id];
foreach ($allowed as $field) if (array_key_exists($field, $data)) { $sets[]="$field=:$field"; $params[":$field"]=$data[$field]; }
if ($id < 1 || !$sets) { http_response_code(400); echo json_encode(['message'=>'Invalid PATCH request']); exit; }
$stmt = $pdo->prepare('UPDATE students SET '.implode(',',$sets).' WHERE id=:id');
$stmt->execute($params);
if ($stmt->rowCount() === 0) { http_response_code(404); echo json_encode(['message'=>'Student not found']); exit; }
$student = $pdo->prepare('SELECT * FROM students WHERE id=?'); $student->execute([$id]);
echo json_encode(['success'=>true,'data'=>$student->fetch()]);
