import 'dart:io';

double balance = 0;
int withdrawCount = 0;
double totalWithdrawToday = 0;
void main() {
  while (true) {
    print("\n========== MAIN MENU ==========");
    print("PLZ select operation from menu");
    print("1) show balance ( عرض الرصيد)");
    print("2)Deposit (إيداع) ");
    print("3)Withdraw (سحب) ");
    print("4) Exit");
    print("Choose option:");
    String? choice = stdin.readLineSync();

    if (choice == "1") {
      Showbalance();
    }
    else if (choice == "2") {
      Deposit();
    }
    else if (choice == "3") {
      Withdraw();
    } else if (choice == "4") {
      print("مع السلامة !");
      break;
    } else {
      print("اختار خيار صحيح !");
    }
  }
}

void Showbalance() {
  print("الرصيد الحالي : $balance");
}

void Deposit() {
  print("أدخل مبلغ الإيداع:");
  double amount = double.parse(stdin.readLineSync()!);
  if (amount <= 0) {
    print("مبلغ غير صالح للإيداع.");
    return;
  }
  balance += amount;
  print("تم إيداع \$${amount}. الرصيد الجديد هو \$${balance}.");
}
void Withdraw() {
  print("أدخل مبلغ السحب:");
  double amount = double.parse(stdin.readLineSync()!);

  if (canWithdraw(amount)) {
    balance -= amount;
    withdrawCount++;
    totalWithdrawToday += amount;
    print("تم سحب \$${amount}. الرصيد الجديد هو \$${balance}.");
  }
}
bool canWithdraw(double amount) {
  if (amount > balance) {
    print("رصيد غير كافٍ للسحب.");
    return false;
  }
  if (withdrawCount >= 3) {
    print("لقد وصلت إلى الحد الأقصى للسحوبات اليومية (3 سحوبات).");
    return false;
  }
  if (amount > 50000) {
    print("تجاوزت الحد الأقصى للسحب لكل عملية (50000).");
    return false;
  }
  if (totalWithdrawToday + amount > 120000) {
    print("تجاوزت الحد الأقصى للسحب اليومي (120000).");
    return false;
  }

  return true;
}


