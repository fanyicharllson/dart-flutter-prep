import 'dart:async';
import 'dart:io';

void main() async {
  var employee = EmployeeSystem();
  await employee.start();
}

class EmployeeSystem {
  final EmployeeService _employeeService = EmployeeService();
  bool _isRunning = true;

  Future<void> start() async {
    print("🏢 WELCOME TO YOUR EMPLOYEE MANAGEMENT SYSTEM 🏢");

    while (_isRunning) {
      _showMenu();
      await _handleUserInput();
    }
    
    print("Thank you for using Employee Management System! 👋");
  }

  void _showMenu() {
    print("\n📋 SELECT FROM THE OPTION BELOW");
    print('=====================================');
    print("1) Create Employee Account");
    print("2) Login to Account");
    print("3) View All Employees (Admin)");
    print("4) About Us");
    print("5) Contact");
    print("6) Exit");
    print('=====================================');
    stdout.write("Enter option(1-6): ");
  }

  Future<void> _handleUserInput() async {
    String? input = stdin.readLineSync();

    switch (input) {
      case '1':
        await _createAccount();
        break;
      case '2':
        await _loginToAccount();
        break;
      case '3':
        await _viewAllEmployees();
        break;
      case '4':
        await _aboutUs();
        break;
      case '5':
        await _contactUs();
        break;
      case '6':
        _isRunning = false;
        break;
      default:
        print("❌ Please enter a valid option (1-6)");
    }
  }

  Future<void> _createAccount() async {
    print("\n🆕 CREATING EMPLOYEE ACCOUNT");
    print("============================");

    stdout.write("Enter full name: ");
    String? name = stdin.readLineSync();

    stdout.write("Enter your occupation: ");
    String? occupation = stdin.readLineSync();

    stdout.write("Enter your department: ");
    String? department = stdin.readLineSync();
    
    stdout.write("Enter your salary: \$");
    String? salaryInput = stdin.readLineSync();

    if (name == null || name.isEmpty) {
      print("❌ Please enter your name!");
      return;
    } else if (occupation == null || occupation.isEmpty) {
      print("❌ Please enter your occupation!");
      return;
    } else if (department == null || department.isEmpty) {
      print("❌ Please enter your department!");
      return;
    }
    
    try {
      double salary = double.parse(salaryInput ?? '0');
      
      if (salary <= 0) {
        print("❌ Salary must be greater than 0!");
        return;
      }
      
      // Simulate processing time
      print("⏳ Creating employee account...");
      await Future.delayed(Duration(seconds: 1));
      
      var employee = await _employeeService.createEmployee(
        name: name,
        occupation: occupation,
        department: department,
        salary: salary,
      );
      
      print("✅ Employee account created successfully!");
      print("📋 Employee Details:");
      print("   Employee ID: ${employee.employeeId}");
      print("   Name: ${employee.name}");
      print("   Department: ${employee.department}");
      print("   Occupation: ${employee.occupation}");
      print("   Salary: \$${employee.salary.toStringAsFixed(2)}");
      
    } catch (e) {
      print("❌ Invalid salary amount!");
    }
  }

  Future<void> _loginToAccount() async {
    print("\n🔐 LOGIN TO EMPLOYEE ACCOUNT");
    print("============================");
    
    stdout.write("Enter Employee ID: ");
    String? idInput = stdin.readLineSync();
    
    if (idInput == null || idInput.isEmpty) {
      print("❌ Employee ID cannot be empty!");
      return;
    }
    
    try {
      int employeeId = int.parse(idInput);
      var employee = _employeeService.getEmployee(employeeId);
      
      if (employee == null) {
        print("❌ Employee not found!");
        return;
      }
      
      print("✅ Login successful!");
      await _showEmployeeMenu(employee);
      
    } catch (e) {
      print("❌ Invalid Employee ID!");
    }
  }
  
  Future<void> _showEmployeeMenu(Employee employee) async {
    bool stayInAccount = true;
    
    while (stayInAccount) {
      print("\n👤 EMPLOYEE MENU - ${employee.name}");
      print("================================");
      print("1. View My Profile");
      print("2. Update Profile");
      print("3. View Payslip");
      print("4. Request Leave");
      print("5. View Leave History");
      print("6. Logout");
      print("================================");
      stdout.write("Choose an option (1-6): ");
      
      String? input = stdin.readLineSync();
      
      switch (input) {
        case '1':
          _viewProfile(employee);
          break;
        case '2':
          await _updateProfile(employee);
          break;
        case '3':
          _viewPayslip(employee);
          break;
        case '4':
          await _requestLeave(employee);
          break;
        case '5':
          _viewLeaveHistory(employee);
          break;
        case '6':
          stayInAccount = false;
          print("👋 Logged out successfully!");
          break;
        default:
          print("❌ Invalid option. Please try again.");
      }
    }
  }
  
  void _viewProfile(Employee employee) {
    print("\n👤 EMPLOYEE PROFILE");
    print("===================");
    print("ID: ${employee.employeeId}");
    print("Name: ${employee.name}");
    print("Department: ${employee.department}");
    print("Occupation: ${employee.occupation}");
    print("Salary: \$${employee.salary.toStringAsFixed(2)}");
    print("Join Date: ${employee.joinDate.toString().substring(0, 10)}");
    print("Status: ${employee.isActive ? 'Active' : 'Inactive'}");
  }
  
  Future<void> _updateProfile(Employee employee) async {
    print("\n✏️ UPDATE PROFILE");
    print("=================");
    print("Leave empty to keep current value");
    
    stdout.write("Current department: ${employee.department} | New: ");
    String? newDept = stdin.readLineSync();
    
    stdout.write("Current occupation: ${employee.occupation} | New: ");
    String? newOccupation = stdin.readLineSync();
    
    bool updated = await _employeeService.updateEmployee(
      employee.employeeId,
      department: newDept?.isEmpty == false ? newDept : null,
      occupation: newOccupation?.isEmpty == false ? newOccupation : null,
    );
    
    if (updated) {
      print("✅ Profile updated successfully!");
    } else {
      print("❌ Failed to update profile!");
    }
  }
  
  void _viewPayslip(Employee employee) {
    print("\n💰 PAYSLIP");
    print("==========");
    var payslip = employee.generatePayslip();
    print("Employee: ${employee.name} (${employee.employeeId})");
    print("Department: ${employee.department}");
    print("Gross Salary: \$${payslip['gross']}");
    print("Tax (10%): -\$${payslip['tax']}");
    print("Net Salary: \$${payslip['net']}");
    print("Pay Period: ${DateTime.now().toString().substring(0, 7)}");
  }
  
  Future<void> _requestLeave(Employee employee) async {
    print("\n🏖️ REQUEST LEAVE");
    print("================");
    
    stdout.write("Enter leave reason: ");
    String? reason = stdin.readLineSync();
    
    stdout.write("Enter number of days: ");
    String? daysInput = stdin.readLineSync();
    
    if (reason == null || reason.isEmpty) {
      print("❌ Please enter leave reason!");
      return;
    }
    
    try {
      int days = int.parse(daysInput ?? '0');
      
      if (days <= 0) {
        print("❌ Days must be greater than 0!");
        return;
      }
      
      print("⏳ Processing leave request...");
      await Future.delayed(Duration(milliseconds: 500));
      
      bool approved = await _employeeService.requestLeave(employee.employeeId, reason, days);
      
      if (approved) {
        print("✅ Leave request submitted successfully!");
      } else {
        print("❌ Failed to submit leave request!");
      }
      
    } catch (e) {
      print("❌ Invalid number of days!");
    }
  }
  
  void _viewLeaveHistory(Employee employee) {
    print("\n📅 LEAVE HISTORY");
    print("================");
    var leaves = employee.getLeaveHistory();
    
    if (leaves.isEmpty) {
      print("📋 No leave records found.");
      return;
    }
    
    for (var leave in leaves) {
      print("${leave['date']} | ${leave['reason']} | ${leave['days']} days | ${leave['status']}");
    }
  }

  Future<void> _viewAllEmployees() async {
    print("\n👥 ALL EMPLOYEES (ADMIN VIEW)");
    print("=============================");
    
    var employees = _employeeService.getAllEmployees();
    
    if (employees.isEmpty) {
      print("📋 No employees found.");
      return;
    }
    
    for (var emp in employees) {
      print("ID: ${emp.employeeId} | Name: ${emp.name} | "
            "Dept: ${emp.department} | Salary: \$${emp.salary.toStringAsFixed(2)}");
    }
    
    print("\nTotal employees: ${employees.length}");
    var totalSalary = employees.fold(0.0, (sum, emp) => sum + emp.salary);
    print("Total monthly payroll: \$${totalSalary.toStringAsFixed(2)}");
  }

  Future<void> _aboutUs() async {
    print("\n ℹ️ ABOUT US");
    print("============");
    print("Employee Management System v1.0");
    print("Built with Dart for learning purposes");
    print("Features: Employee management, payroll, leave tracking");
    print("Developed by: Fanyi Charllson");
  }
  
  Future<void> _contactUs() async {
    print("\n📞 CONTACT US");
    print("=============");
    print("Email: support@company.com");
    print("Phone: +1-234-567-8900");
    print("Address: 123 Business St, City, State");
    print("Business Hours: Mon-Fri 9AM-5PM");
  }
}


// CLASSES - Employee Management System

class Employee {
  final int employeeId;
  final String name;
  String department;
  String occupation;
  final double salary;
  final DateTime joinDate;
  final bool isActive;
  final List<Map<String, dynamic>> _leaveHistory = [];

  Employee({
    required this.employeeId,
    required this.name,
    required this.department,
    required this.occupation,
    required this.salary,
    DateTime? joinDate,
    this.isActive = true,
  }) : joinDate = joinDate ?? DateTime.now();
  
  Map<String, String> generatePayslip() {
    double gross = salary;
    double tax = gross * 0.1; // 10% tax
    double net = gross - tax;
    
    return {
      'gross': gross.toStringAsFixed(2),
      'tax': tax.toStringAsFixed(2),
      'net': net.toStringAsFixed(2),
    };
  }
  
  List<Map<String, dynamic>> getLeaveHistory() {
    return List.unmodifiable(_leaveHistory);
  }
  
  void addLeaveRecord(String reason, int days) {
    _leaveHistory.add({
      'date': DateTime.now().toString().substring(0, 10),
      'reason': reason,
      'days': days,
      'status': 'Approved'
    });
  }
}

// Business logic
class EmployeeService {
  final Database _database = Database();
  int _nextEmployeeId = 1001;
  
  Future<Employee> createEmployee({
    required String name,
    required String occupation,
    required String department,
    required double salary,
  }) async {
    await Future.delayed(Duration(milliseconds: 300));
    
    var employee = Employee(
      employeeId: _nextEmployeeId++,
      name: name,
      occupation: occupation,
      department: department,
      salary: salary,
    );
    
    _database.addEmployee(employee);
    return employee;
  }
  
  Employee? getEmployee(int employeeId) {
    return _database.getEmployeeById(employeeId);
  }
  
  List<Employee> getAllEmployees() {
    return _database.getAllEmployees();
  }
  
  Future<bool> updateEmployee(int employeeId, {String? department, String? occupation}) async {
    await Future.delayed(Duration(milliseconds: 200));
    
    var employee = _database.getEmployeeById(employeeId);
    if (employee == null) return false;
    
    if (department != null) employee.department = department;
    if (occupation != null) employee.occupation = occupation;
    
    return true;
  }
  
  Future<bool> requestLeave(int employeeId, String reason, int days) async {
    await Future.delayed(Duration(milliseconds: 300));
    
    var employee = _database.getEmployeeById(employeeId);
    if (employee == null) return false;
    
    employee.addLeaveRecord(reason, days);
    return true;
  }
}

// List to store employees
class Database {
  final List<Employee> _employees = [];

  void addEmployee(Employee employee) {
    _employees.add(employee);
  }
  
  Employee? getEmployeeById(int id) {
    try {
      return _employees.firstWhere((emp) => emp.employeeId == id);
    } catch (e) {
      return null;
    }
  }
  
  List<Employee> getAllEmployees() {
    return List.unmodifiable(_employees);
  }
}


