import 'dart:io';

void main() {
  var firstName = 'Mohamaed';
  String lastName = "Peter";

  print(firstName + " " + lastName);

  stdout.writeln("Hello what is your name: ");
  String? name = stdin.readLineSync();

  // print("Your Name is " + (name ?? "Unknown"));

  print('Your Name is $name');

  //variable

  //double --
  double dAmmount = 10.10;
  var dAmmount1 = 200.10;

  print('Double variable =  $dAmmount1 $dAmmount');

  //dynamoc variable(int)
  dynamic strongVariable = 200;
  print('Dynamic variable: $strongVariable');

  strongVariable = "Paul";
  print('String dynamic variable: $strongVariable');

  bool isLoading = true;
  var isSubmiting = false;
  print('Boolean Values: $isSubmiting $isLoading');

  // String ->int
  var one = int.parse('1');
  assert(one == 1);

  // string -> double
  var two = double.parse('1.23');
  assert(two == 1.23);

  // IMPORTANT FLUTTER CONCEPTS BELOW:
  
  // 1. COLLECTIONS - Very important in Flutter for lists of widgets
  List<String> fruits = ['Apple', 'Banana', 'Orange'];
  print('Fruits: $fruits');
  
  // Adding to list
  fruits.add('Mango');
  print('After adding: $fruits');
  
  // Map - key-value pairs (like JSON)
  Map<String, int> ages = {
    'John': 25,
    'Jane': 30,
    'Bob': 35
  };
  print('Ages: $ages');
  print('John is ${ages['John']} years old');
  
  // LOOPS - Essential for DRY principle and Flutter widgets
  print('\n=== LOOPS FOR LISTS ===');
  
  // 1. For-in loop (most common in Flutter)
  print('1. For-in loop:');
  for (String fruit in fruits) {
    print('- $fruit');
  }
  
  // 2. Traditional for loop with index
  print('\n2. For loop with index:');
  for (int i = 0; i < fruits.length; i++) {
    print('${i + 1}. ${fruits[i]}');
  }
  
  // 3. forEach method (functional style)
  print('\n3. forEach method:');
  fruits.forEach((fruit) => print('* $fruit'));
  
  // 4. Loop through Map
  print('\n4. Loop through Map:');
  ages.forEach((name, age) {
    print('$name is $age years old');
  });
  
  // 5. For-in with Map entries
  print('\n5. For-in with Map entries:');
  for (var entry in ages.entries) {
    print('${entry.key}: ${entry.value}');
  }
  
  // FLUTTER-SPECIFIC LOOP PATTERNS
  print('\n=== FLUTTER WIDGET PATTERNS ===');
  
  // 6. Creating widgets from list (very common in Flutter)
  List<String> menuItems = ['Home', 'Profile', 'Settings', 'Logout'];
  print('6. Creating menu items:');
  var menuWidgets = <String>[];
  for (String item in menuItems) {
    menuWidgets.add('MenuItem: $item');
  }
  print('Menu widgets: $menuWidgets');
  
  // 7. Using map() to transform lists (Flutter favorite!)
  print('\n7. Using map() to transform:');
  var uppercaseFruits = fruits.map((fruit) => fruit.toUpperCase()).toList();
  print('Uppercase fruits: $uppercaseFruits');
  
  // 8. Filtering lists with where()
  print('\n8. Filtering with where():');
  var longFruits = fruits.where((fruit) => fruit.length > 5).toList();
  print('Long fruit names: $longFruits');
  
  // 9. List generation (useful for Flutter)
  print('\n9. List generation:');
  var numbers = List.generate(5, (index) => index * 2);
  print('Generated numbers: $numbers');
  
  // 10. Nested loops for 2D data (like grid layouts)
  print('\n10. Nested loops for grid:');
  var grid = [
    ['A1', 'A2', 'A3'],
    ['B1', 'B2', 'B3'],
    ['C1', 'C2', 'C3']
  ];
  
  for (int row = 0; row < grid.length; row++) {
    for (int col = 0; col < grid[row].length; col++) {
      print('Position [$row][$col]: ${grid[row][col]}');
    }
  }
  
  // 2. FUNCTIONS - Essential for Flutter widgets and event handling
  printWelcome('Flutter Developer');
  
  var result = addNumbers(10, 20);
  print('Sum: $result');
  
  // 3. CLASSES - Everything in Flutter is a class/widget
  var person = Person('Alice', 28);
  person.introduce();
  
  // 4. NAMED PARAMETERS - Very common in Flutter widgets
  var student = Student(name: 'Bob', age: 22, grade: 'A');
  student.displayInfo();
}

// Function examples
void printWelcome(String name) {
  print('Welcome to Flutter development, $name!');
}

int addNumbers(int a, int b) {
  return a + b;
}

// Class example - similar to Flutter widgets
class Person {
  String name;
  int age;
  
  // Constructor
  Person(this.name, this.age);
  
  void introduce() {
    print('Hi, I am $name and I am $age years old');
  }
}

// Named parameters - very important for Flutter
class Student {
  String name;
  int age;
  String grade;
  
  // Named constructor parameters (like Flutter widgets)
  Student({required this.name, required this.age, this.grade = 'B'});
  
  void displayInfo() {
    print('Student: $name, Age: $age, Grade: $grade');
  }
}
