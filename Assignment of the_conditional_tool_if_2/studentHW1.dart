import 'dart:io';

void main() {

  print("أدخل اسم الطالب:");
  String name = stdin.readLineSync()!;

  print("أدخل درجة المادة 1:");
  int grade1 = int.parse(stdin.readLineSync()!);

  print("أدخل درجة المادة 2:");
  int grade2 = int.parse(stdin.readLineSync()!);

  print("أدخل درجة المادة 3:");
  int grade3 = int.parse(stdin.readLineSync()!);


  int total = grade1 + grade2 + grade3;


  String result = (grade1 >= 50 && grade2 >= 50 && grade3 >= 50) ? "نجاح" : "رسوب";

 
  print("\nاسم الطالب: $name");
  print("مجموع الدرجات: $total");
  print("النتيجة: $result");
}
