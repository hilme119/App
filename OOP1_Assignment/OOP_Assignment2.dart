class Car {
  int _carID;
  String _carName;
  String _carType;
  double _carPrice;
  final double _discount = 0.15;
  double _totalPrice = 0;

  Car(this._carID, this._carName, this._carType, this._carPrice) {
    _totalPrice = _carPrice - (_carPrice * _discount);
  }

  void setId(int id) {
    _carID = id;
  }

  void setName(String name) => _carName = name;
  void setType(String type) => _carType = type;
  void setPrice(double price) {
    _carPrice = price;
    _totalPrice = _carPrice - (_carPrice * _discount);
  }

  int getId() => _carID;
  String getName() => _carName;
  String getType() => _carType;
  double getPrice() => _carPrice;
  double getDiscount() => _discount;
  double getTotalPrice() => _totalPrice;

  void gerCarInfo() {
    print("رقم السيارة: $_carID");
    print("اسم السيارة: $_carName");
    print("نوع السيارة: $_carType");
    print("سعر السيارة قبل الخصم: $_carPrice");
    print("قيمة الخصم: $_discount");
    print("السعر بعد الخصم: ${getTotalPrice()}");
    print("------------------------------------------");
  }
}

void main() {
  Car car1 = Car(1, "تويوتا", "سيدان", 40000.0);
  car1.gerCarInfo();

  Car car2 = Car(2, "هوندا", "هاتشباك", 35000.0);
  car2.gerCarInfo();

  car1.setPrice(200000);
  car1.setType("دفع رباعي");
  print("------------------------------------------");
  print("سعر السبارة بعد التعديل : ${car1.getPrice()}");
  print("نوع السيارة بعد التعديل : ${car1.getType()}");
  print("السعر الاجمالي بعد تعديل السعر : ${car1.getTotalPrice()}");
  print("------------------------------------------");
}
