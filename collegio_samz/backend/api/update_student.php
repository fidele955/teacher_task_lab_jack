<?php
require_once '../config/database.php';
if ($_SERVER['REQUEST_METHOD'] !== 'PUT') { http_response_code(405); echo json_encode(['message'=>'Method not allowed']); exit; }
$id = (int)($_GET['id'] ?? 0); $data = json_decode(file_get_contents('php://input'), true);
if ($id < 1) { http_response_code(400); echo json_encode(['message'=>'Student ID is required']); exit; }
$sql = 'UPDATE students SET student_id=:student_id,first_name=:first_name,last_name=:last_name,gender=:gender,date_of_birth=:date_of_birth,email=:email,phone=:phone,class_name=:class_name,academic_year=:academic_year WHERE id=:id';
$stmt = $pdo->prepare($sql);
$stmt->execute([':id'=>$id,':student_id'=>$data['student_id']??'',':first_name'=>$data['first_name']??'',':last_name'=>$data['last_name']??'',':gender'=>$data['gender']??null,':date_of_birth'=>$data['date_of_birth']??null,':email'=>$data['email']??'',':phone'=>$data['phone']??null,':class_name'=>$data['class_name']??null,':academic_year'=>$data['academic_year']??null]);
if ($stmt->rowCount() === 0) { http_response_code(404); echo json_encode(['message'=>'Student not found']); exit; }
$student = $pdo->prepare('SELECT * FROM students WHERE id=?'); $student->execute([$id]);
echo json_encode(['success'=>true,'data'=>$student->fetch()]);
