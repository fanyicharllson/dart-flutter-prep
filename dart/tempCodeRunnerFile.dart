
void main() {
  // Example of using a for loop to iterate over a list
  List<String> fruits = ["Apple", "Banana", "Cherry"];

  for (String fruit  in fruits) {
    print('Fruit: $fruit');
  }

  //
  Map<String, int> ages = {
    'Alice': 30,
    'Bob': 25,
    'Charlie': 35
  };

  ages.forEach((name, age) {
    print('$name is $age years old');
  });
}