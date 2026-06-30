// Question 5: Advanced Features & Mixins

// 1. Mixin Payable
mixin Payable {
  double calculateSalary(double baseSalary, double bonus) {
    return baseSalary + bonus;
  }

  void processPayment(double amount) {
    print('Payment processed: $amount');
  }
}

// 2. Mixin Reportable
mixin Reportable {
  String generateReport(String employeeName, String department) {
    return 'Report: Monthly report for $employeeName in $department department';
  }
}

// 3. Abstract Class Employee
abstract class Employee {
  String name;
  String id;
  String department;

  Employee(this.name, this.id, this.department);

  String getJobTitle();
  double getBaseSalary();

  void displayInfo();
}

// 4. Manager Class
class Manager extends Employee with Payable, Reportable {
  int teamSize;

  Manager(
    String name,
    String id,
    String department,
    this.teamSize,
  ) : super(name, id, department);

  @override
  String getJobTitle() {
    return "Manager";
  }

  @override
  double getBaseSalary() {
    return 8000.0;
  }

  @override
  void displayInfo() {
    print(
      "Manager: $name (ID: $id, Department: $department, Team Size: $teamSize)",
    );
  }
}

// 5. Developer Class
class Developer extends Employee with Payable {
  String programmingLanguage;

  Developer(
    String name,
    String id,
    String department,
    this.programmingLanguage,
  ) : super(name, id, department);

  @override
  String getJobTitle() {
    return "Senior Developer";
  }

  @override
  double getBaseSalary() {
    return 6000.0;
  }

  @override
  void displayInfo() {
    print(
      "Developer: $name (ID: $id, Department: $department, Language: $programmingLanguage)",
    );
  }
}

// 6. Main Function
void main() {
  // Create Manager
  Manager manager = Manager(
    "John Smith",
    "M001",
    "IT",
    5,
  );

  // Create Developer
  Developer developer = Developer(
    "Alice Johnson",
    "D001",
    "IT",
    "Dart",
  );

  // ===== Manager =====
  manager.displayInfo();
  print("Job Title: ${manager.getJobTitle()}");

  double managerBaseSalary = manager.getBaseSalary();
  print("Base Salary: $managerBaseSalary");

  double managerSalary = manager.calculateSalary(managerBaseSalary, 1000.0);
  print("Calculated Salary: $managerSalary");

  manager.processPayment(managerSalary);

  print(manager.generateReport(manager.name, manager.department));

  print("");

  // ===== Developer =====
  developer.displayInfo();
  print("Job Title: ${developer.getJobTitle()}");

  double developerBaseSalary = developer.getBaseSalary();
  print("Base Salary: $developerBaseSalary");

  double developerSalary =
      developer.calculateSalary(developerBaseSalary, 500.0);
  print("Calculated Salary: $developerSalary");

  developer.processPayment(developerSalary);
}
