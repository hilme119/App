import 'dart:io';

void main() {

  print("أدخل الراتب الأساسي:");
  double basicSalary = double.parse(stdin.readLineSync()!);

  print("أدخل عدد ساعات العمل الإضافية خلال الشهر :");
  int overtimeHours = int.parse(stdin.readLineSync()!);

  double hourlyWage = basicSalary * 0.012;

  double overtimePay = hourlyWage * overtimeHours;

  double netSalary = basicSalary + overtimePay;

  print("أجر الساعة: \$${hourlyWage}");
  print("صافي الراتب: \$${netSalary}");
}
