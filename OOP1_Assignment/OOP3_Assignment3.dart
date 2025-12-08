class BankAccount {
  int accountNumber;
  String accountName;
  double balance;

  BankAccount(this.accountNumber, this.accountName, this.balance);

  void getBalance() {
    print("رصيد الحساب: $balance");
  }

  void printAccountInfo() {
    print("====== معلومات الحساب ======");
    print("رقم الحساب: $accountNumber");
    print("اسم صاحب الحساب: $accountName");
    print("الرصيد: $balance");
  }
}

class SavingAccount extends BankAccount {
  double interestRate = 0.12;

  SavingAccount(super.accountNumber, super.accountHolder, super.balance);

  double getInterest() {
    return balance * interestRate;
  }

  void printSavingInfo() {
    printAccountInfo();
    print("معدل الفائدة: $interestRate");
    print("الفائدة المكتسبة: ${getInterest()}");
  }
}

class CheckingAccount extends BankAccount {
  double? amount;

  CheckingAccount(super.accountNumber, super.accountName, super.balance);
  void deposit(double amount) {
    balance += amount;
    print("====== معلومات حساب $accountName ======");
    print("تم الإيداع: $amount");
  }

  void withdraw(double amount) {
    if (amount <= balance) {
      balance -= amount;
      print("تم السحب: $amount");
      print("====== من حساب $accountName ======");
      print("الرصيد المتبقي: $balance");
    } else {
      print("رصيد غير كافٍ للسحب");
    }
  }

  void printCheckingInfo() {
    printAccountInfo();
    print("====== معلومات حساب $accountName ======");
    print("المبلغ المتاح للسحب: $balance");
  }
}

void main() {
  SavingAccount s1 = SavingAccount(100512, "حلمي مختار الزمر", 100000);
  s1.printSavingInfo();
  CheckingAccount c1 = CheckingAccount(100513, "عمرو مختار", 50000);
  c1.deposit(20000);
  c1.printCheckingInfo();
  c1.withdraw(10000);
}
