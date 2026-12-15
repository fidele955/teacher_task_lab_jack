<?php
require_once '../config/database.php';
if ($_SERVER['REQUEST_METHOD'] !== 'POST') { http_response_code(405); echo json_encode(['message'=>'Method not allowed']); exit; }
$data = json_decode(file_get_contents('php://input'), true);
$required = ['student_id','first_name','last_name','email'];
foreach ($required as $field) if (empty($data[$field])) { http_response_code(422); echo json_encode(['message'=>"$field is required"]); exit; }
if (!filter_var($data['email'], FILTER_VALIDATE_EMAIL)) { http_response_code(422); echo json_encode(['message'=>'Invalid email address']); exit; }
try {
    $sql = 'INSERT INTO students (student_id,first_name,last_name,gender,date_of_birth,email,phone,class_name,academic_year) VALUES (:student_id,:first_name,:last_name,:gender,:date_of_birth,:email,:phone,:class_name,:academic_year)';
    $stmt = $pdo->prepare($sql);
    $stmt->execute([':student_id'=>$data['student_id'],':first_name'=>$data['first_name'],':last_name'=>$data['last_name'],':gender'=>$data['gender']??null,':date_of_birth'=>$data['date_of_birth']??null,':email'=>$data['email'],':phone'=>$data['phone']??null,':class_name'=>$data['class_name']??null,':academic_year'=>$data['academic_year']??null]);
    $id = (int)$pdo->lastInsertId();
    $student = $pdo->query("SELECT * FROM students WHERE id={$id}")->fetch();
    http_response_code(201); echo json_encode(['success'=>true,'data'=>$student]);
} catch (PDOException $e) {
    http_response_code(409); echo json_encode(['success'=>false,'message'=>'Duplicate student ID or email']);
}
