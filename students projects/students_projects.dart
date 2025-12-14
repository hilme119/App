import 'dart:io';

void main() {
  List<Students> students = [];
  int id;
  String name;
  String migor;
  double marks;
  String options;
  int searchCount = 0;

  while (true) {
    print(
      "Enter (a) add | (d) display | (s) search | (u) update | (r) remove | any key exit",
    );
    options = stdin.readLineSync()!;

    if (options == "a") {
      print("Enter Student ID ");
      id = int.parse(stdin.readLineSync()!);

      print("Enter student Name ");
      name = stdin.readLineSync()!;

      print("Enter student Migor ");
      migor = stdin.readLineSync()!;

      print("Enter student Marks ");
      marks = double.parse(stdin.readLineSync()!);

      Students s1 = Students();
      s1.addStudents(id, name, migor, marks);
      students.add(s1);
    } else if (options == "s") {
      searchCount = 0;

      print(
        "Enter (i) ID \nEnter (n) Name \nEnter (m) Migor \nEnter (mr) Marks",
      );
      String searchOption = stdin.readLineSync()!;

      print("Enter the word you want to search ");
      String word = stdin.readLineSync()!;

      for (int i = 0; i < students.length; i++) {
        if (searchOption == "i" &&
                students[i].searchByID().toString() == word ||
            searchOption == "n" && students[i].searchByName() == word ||
            searchOption == "m" && students[i].searchByMigor() == word ||
            searchOption == "mr" &&
                students[i].searchByMarks().toString() == word) {
          searchCount++;
          students[i].displayStudentsInfo();
        }
      }

      if (searchCount == 0) print("no data for your search");
    } else if (options == "d") {
      for (int i = 0; i < students.length; i++) {
        students[i].displayStudentsInfo();
      }
    } else if (options == "u") {
      print("Enter Student ID to update:");
      int updateID = int.parse(stdin.readLineSync()!);

      for (int i = 0; i < students.length; i++) {
        if (students[i].sID == updateID) {
          print("Enter new Name:");
          students[i].sName = stdin.readLineSync();

          print("Enter new Migor:");
          students[i].sMigor = stdin.readLineSync();

          print("Enter new Marks:");
          students[i].sMarks = double.parse(stdin.readLineSync()!);

          print("Student Updated");
          break;
        }
      }
    } else if (options == "r") {
      print("Enter Student ID to delete:");
      int deleteID = int.parse(stdin.readLineSync()!);

      students.removeWhere((s) => s.sID == deleteID);
      print("Student Deleted");
    } else {
      break;
    }
  }
}

class Students {
  int? sID;
  String? sName;
  String? sMigor;
  double? sMarks;

  addStudents(id, name, migor, marks) {
    sID = id;
    sName = name;
    sMigor = migor;
    sMarks = marks;
  }

  searchByID() {
    return sID;
  }

  searchByName() {
    return sName;
  }

  searchByMigor() {
    return sMigor;
  }

  searchByMarks() {
    return sMarks;
  }

  displayStudentsInfo() {
    print("=" * 40);
    print("Student ID : $sID");
    print("Student Name : $sName");
    print("Student Migor : $sMigor");
    print("Student Marks : $sMarks");
    print("=" * 40);
  }
}
