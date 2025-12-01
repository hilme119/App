import 'dart:io';

void main() {
  while (true) {
    print("\n========== MAIN MENU ==========");
    print("1) IF Programs");
    print("2) SWITCH Programs");
    print("3) Exit");
    print("Choose option:");
    String? choice = stdin.readLineSync();

    if (choice == "1") {
      showIfMenu();
    } else if (choice == "2") {
      showSwitchMenu();
    } else if (choice == "3") {
      print("مع السلامة !");
      break;
    } else {
      print("اختار خيار صحيح !");
    }
  }
}

void showIfMenu() {
  print("\n========== IF MENU ==========");
  print("1) تحقق من العدد انه زوجي او فردي ");
  print("2) تحقق من العمر ");
  print("3) نوع الطلب ");
  print("4) تحقق من صحة كلمة مرور المستخدم");
  print("اختار مهمة :");
  String? ch = stdin.readLineSync();

  switch (ch) {
    case "1":
      evenOdd();
      break;
    case "2":
      ageCheck();
      break;
    case "3":
      foodCheck();
      break;
    case "4":
      passwordCheck();
      break;
    default:
      print("الرجاء اختيار عدد صحيح");
  }
}

void showSwitchMenu() {
  print("\n========== SWITCH MENU ==========");
  print("1) المستوى التعليمي للطالب ");
  print("2) التحقق من رقم الشهر ");
  print("3) التحقق من حالة الطقس ");
  print("4) اله حاسبة");
  print("5) نوع الفصل ");
  print("اختار مهمة:");
  String? ch = stdin.readLineSync();

  switch (ch) {
    case "1":
      educationLevel();
      break;
    case "2":
      monthValidity();
      break;
    case "3":
      weatherState();
      break;
    case "4":
      calculator();
      break;
    case "5":
      season();
      break;
    default:
      print("  الرجاء اختيار مهمة صحيحة");
  }
}

////////////////////////////////////
//       IF FUNCTIONS
////////////////////////////////////

void evenOdd() {
  print("ادخل الرقم :");
  int number = int.parse(stdin.readLineSync()!);

  if (number % 2 == 0) {
    print("العدد زوجي ");
  } else {
    print(" العدد فردي ");
  }
}

void ageCheck() {
  print("ادخل العمر :");
  int age = int.parse(stdin.readLineSync()!);

  if (age >= 18) {
    print("عمر الشخص اكبر من 18");
  } else {
    print("عمر الشخص اصغر من 18");
  }
}

void foodCheck() {
  print("أدخل الطعام (pizza/burger/shawarma):");
  String food = stdin.readLineSync()!.toLowerCase();

  if (food == "pizza") {
    print("طلبك هو بيتزا");
  } else if (food == "burger") {
    print("طلبك هو برجر");
  } else if (food == "shawarma") {
    print("طلبك هو شاورما");
  } else {
    print("الرجاء ادخل طلبك بشكل صحيح ");
  }
}

void passwordCheck() {
  print("ادخل password:");
  String password = stdin.readLineSync()!;

  if (password == "12345") {
    print("صحيحة password");
  } else {
    print("خاطئة password");
  }
}

////////////////////////////////////
//       SWITCH FUNCTIONS
////////////////////////////////////

void educationLevel() {
  print("أدخل مستوى التعليم:");
  String level = stdin.readLineSync()!;

  switch (level) {
    case "secondary":
      print("المستوى التعليمي ثانوي ");
      break;
    case "Bachelors":
      print("المستوى التعليمي بكالوريوس");
      break;
    case "Master":
      print("المستوى التعليمي ماجستير ");
      break;
    case "Doctorate":
      print("المستوى التعليمي دكتوراه");
      break;
    default:
      print("لايوجد مستوى تعليمي له");
  }
}

void monthValidity() {
  print("أدخل رقم الشهر:");
  int month = int.parse(stdin.readLineSync()!);

  switch (month) {
    case 1:
      print("يناير ");
      break;
    case 2:
      print("فبراير ");
      break;
    case 3:
      print("مارس");
      break;
    case 4:
      print("ابريل ");
      break;
    case 5:
      print("مايو");
      break;
    case 6:
      print("يونيو");
      break;
    case 7:
      print("يوليو");
      break;
    case 8:
      print("اغسطس");
      break;
    case 9:
      print("سبتمبر");
      break;
    case 10:
      print("اكتوبر");
      break;
    case 11:
      print("نوفمبر");
      break;
    case 12:
      print("ديسمبر");
      break;
    default:
      print("لايوجد شهر");
  }
}

void weatherState() {
  print("أدخل الطقس (مشمس/ممطر/غائم):");
  String weather = stdin.readLineSync()!;

  switch (weather) {
    case "Sunny":
      print("الطقس مشمس");
      break;
    case "Rainy":
      print("الطقس ممطر");
      break;
    case "Cloudy":
      print("الطقس غائم");
      break;
    default:
      print("لايوجد طقس");
  }
}

void calculator() {
  print("ادخل الرقم الاول :");
  double a = double.parse(stdin.readLineSync()!);

  print("ادخل الرقم الثاني :");
  double b = double.parse(stdin.readLineSync()!);

  print("ادخل العملية الحسابية (+, -, *, /):");
  String op = stdin.readLineSync()!;

  switch (op) {
    case "+":
      print(" ${a + b} النتيجة :");
      break;
    case "-":
      print(" ${a - b} النتيجة :");
      break;
    case "*":
      print(" ${a * b} النتيجة :");
      break;
    case "/":
      print(" ${a / b} النتيجة :");
      break;
    default:
      print("الرجاء اختار عملية حسابية صحيحة ");
  }
}

void season() {
  print("ادخل رقم الشهر لمعرفة فصل السنة:");
  int month = int.parse(stdin.readLineSync()!);

  switch (month) {
    case 12:
    case 1:
    case 2:
      print("شتاء");
      break;
    case 3:
    case 4:
    case 5:
      print("ربيع");
      break;
    case 6:
    case 7:
    case 8:
      print("صيف");
      break;
    case 9:
    case 10:
    case 11:
      print("خريف ");
      break;
    default:
      print("الرجاء ادخال شهر صحيح");
  }
}
