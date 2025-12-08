import 'dart:io';

class Car {
  String brand;
  int year;
  bool isElectric;
  double price;
  int passengerCapacity;
  Car(
    this.brand,
    this.year,
    this.isElectric,
    this.price,
    this.passengerCapacity,
  );

  void checkElectric() {
    if (isElectric) {
      print("السيارة كهربائية");
    } else {
      print("السيارة تقليدية");
    }
  }

  void checkYear() {
    if (year >= 1890 && year <= 2025)
      print("سنة الإصدار صحيحة");
    else
      print("سنة الإصدار غير صحيحة");
  }

  double calculateMaintenanceCost() {
    return price * 0.10;
  }

  void getCarInfo() {
    print("اسم السيارة: $brand");
    print("سنة الإصدار: $year");
    print("هل كهربائية: $isElectric");
    print("السعر: $price");
    print("عدد الركاب: $passengerCapacity");
  }
}

void main() {
  Car Car1 = Car("تويوتا", 2020, false, 30000.0, 5);
  Car1.getCarInfo();
  Car1.checkElectric();
  Car1.checkYear();
  print("تكلفة الصيانة السنوية: ${Car1.calculateMaintenanceCost()}");

  print("\n ------------ادخل معلومات السيارة الثانية ------------\n");
  stdout.write("ادخل اسم السيارة: ");
  String brand = stdin.readLineSync()!;
  stdout.write("ادخل سنة الإصدار: ");
  String yearInput = stdin.readLineSync()!;
  int year = int.parse(yearInput);
  stdout.write("هل السيارة كهربائية؟ (1 نعم – 0 لا): ");
  int electricInput = int.parse(stdin.readLineSync()!);
  bool isElectric = electricInput == 1;

  stdout.write("ادخل سعر السيارة: ");
  String priceInput = stdin.readLineSync()!;
  double price = double.parse(priceInput);
  stdout.write("ادخل عدد الركاب: ");
  String passengerInput = stdin.readLineSync()!;
  int passengerCapacity = int.parse(passengerInput);

  Car Car2 = Car(brand, year, isElectric, price, passengerCapacity);
  Car2.getCarInfo();
  Car2.checkElectric();
  Car2.checkYear();
  print("تكلفة الصيانة السنوية: ${Car2.calculateMaintenanceCost()}");
}
