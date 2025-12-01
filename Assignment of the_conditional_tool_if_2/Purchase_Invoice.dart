import 'dart:io';

void main() {

  print("أدخل مبلغ الشراء:");
  double amount = double.parse(stdin.readLineSync()!);


  double discount = 0;

  if (amount >= 10000 && amount < 20000) {
    discount = amount * 0.07;
  } else if (amount >= 20000) {
    discount = amount * 0.12;
  }


  double finalAmount = amount - discount;


  print("مبلغ الشراء الأصلي: \$${amount}");
  print("قيمة الخصم: \$${discount}");
  print("المبلغ النهائي بعد الخصم: \$${finalAmount}");
}
