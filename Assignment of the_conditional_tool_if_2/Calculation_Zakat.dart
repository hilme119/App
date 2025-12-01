import 'dart:io';

void main() {
  
  print("أدخل المبلغ المالي:");
  double amount = double.parse(stdin.readLineSync()!);

  print("أدخل عدد الأشهر:");
  int months = int.parse(stdin.readLineSync()!);

  if (amount >= 955000 && months >= 12) {
    double zakat = amount * 0.025;
    double remainingAmount = amount - zakat;

    print("قيمة الزكاة: \$${zakat}");
    print("المبلغ المتبقي: \$${remainingAmount}");
  } else {
    print("لا زكاة");
  }
}
