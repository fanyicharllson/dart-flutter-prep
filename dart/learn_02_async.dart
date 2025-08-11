import 'dart:async';
import 'dart:io';

// ASYNCHRONOUS PROGRAMMING - CRITICAL FOR FLUTTER APPS
// This is how you'll handle API calls, file operations, user interactions, etc.

void main() async {
  print('=== ASYNC/AWAIT EXAMPLES ===');
  
  // Example 1: Simple async function
  print('1. Fetching user data...');
  var userData = await fetchUserData();
  print('User: $userData');
  
  // Example 2: Multiple async operations
  print('\n2. Loading multiple data sources...');
  await loadMultipleData();
  
  // Example 3: Error handling with async
  print('\n3. Error handling...');
  await handleAsyncErrors();
  
  // Example 4: Working with Streams (like listening to user input)
  print('\n4. Stream example (press Enter 3 times, then type "exit"):');
  await listenToUserInput();
}

// Example 1: Basic async function (like API call)
Future<Map<String, dynamic>> fetchUserData() async {
  // Simulate network delay
  await Future.delayed(Duration(seconds: 1));
  
  // Simulate API response
  return {
    'id': 1,
    'name': 'John Doe',
    'email': 'john@example.com'
  };
}

// Example 2: Multiple async operations
Future<void> loadMultipleData() async {
  // Sequential loading
  print('Loading user...');
  var user = await fetchUserData();
  print('User loaded: ${user['name']}');
  
  print('Loading posts...');
  var posts = await fetchUserPosts(user['id']);
  print('Posts loaded: ${posts.length} posts');
  
  // Parallel loading (faster)
  print('\nLoading data in parallel...');
  var userFuture = fetchUserData();
  var postsFuture = fetchUserPosts(1);
  var settingsFuture = fetchUserSettings(1);
  
  var userData2 = await userFuture;
  var postsData = await postsFuture;
  var settingsData = await settingsFuture;
  
  print('All data loaded simultaneously!');
  print('User: ${userData2['name']}');
  print('Posts: ${postsData.length}');
  print('Settings: ${settingsData['theme']}');
}

Future<List<Map<String, dynamic>>> fetchUserPosts(int userId) async {
  await Future.delayed(Duration(milliseconds: 800));
  return [
    {'id': 1, 'title': 'My first post', 'userId': userId},
    {'id': 2, 'title': 'Learning Flutter', 'userId': userId},
  ];
}

Future<Map<String, dynamic>> fetchUserSettings(int userId) async {
  await Future.delayed(Duration(milliseconds: 600));
  return {
    'userId': userId,
    'theme': 'dark',
    'notifications': true
  };
}

// Example 3: Error handling
Future<void> handleAsyncErrors() async {
  try {
    var result = await riskyAsyncOperation();
    print('Success: $result');
  } catch (e) {
    print('Error caught: $e');
  } finally {
    print('Cleanup completed');
  }
}

Future<String> riskyAsyncOperation() async {
  await Future.delayed(Duration(milliseconds: 500));
  // Simulate random error
  if (DateTime.now().millisecond % 2 == 0) {
    throw Exception('Random network error occurred!');
  }
  return 'Operation successful!';
}

// Example 4: Streams (like listening to user events in Flutter)
Future<void> listenToUserInput() async {
  var controller = StreamController<String>();
  var inputCount = 0;
  
  // Listen to the stream
  controller.stream.listen(
    (data) {
      print('Received: $data');
      inputCount++;
      
      if (inputCount >= 3) {
        print('Received 3 inputs, stopping...');
        controller.close();
      }
    },
    onError: (error) => print('Error: $error'),
    onDone: () => print('Stream closed'),
  );
  
  // Simulate adding data to stream
  while (!controller.isClosed) {
    var input = stdin.readLineSync();
    if (input == 'exit') {
      break;
    }
    controller.add(input ?? 'empty input');
  }
  
  controller.close();
}

// FLUTTER-SPECIFIC ASYNC PATTERNS YOU'LL USE:

// 1. FutureBuilder widget pattern
class ApiService {
  static Future<List<String>> getItems() async {
    await Future.delayed(Duration(seconds: 2));
    return ['Item 1', 'Item 2', 'Item 3'];
  }
}

// 2. State management with async
class UserRepository {
  Future<User> loginUser(String email, String password) async {
    // Simulate API call
    await Future.delayed(Duration(seconds: 1));
    
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password required');
    }
    
    return User(
      id: 1,
      name: 'John Doe',
      email: email,
    );
  }
}

class User {
  final int id;
  final String name;
  final String email;
  
  User({required this.id, required this.name, required this.email});
  
  @override
  String toString() => 'User(id: $id, name: $name, email: $email)';
}
