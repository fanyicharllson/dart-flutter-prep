// FLUTTER-SPECIFIC DART PATTERNS
// These patterns are exactly what you'll use when building Flutter widgets

void main() {
  print('=== FLUTTER WIDGET PATTERNS ===');
  
  // 1. Widget-like classes with named parameters
  var appBar = MyAppBar(
    title: 'My App',
    backgroundColor: 'blue',
    showBackButton: true,
  );
  appBar.display();
  
  // 2. Builder pattern (common in Flutter)
  var button = ButtonBuilder()
    .text('Click Me')
    .color('red')
    .onPressed(() => print('Button clicked!'))
    .build();
  button.display();
  
  // 3. Inheritance (like extending StatelessWidget)
  var customWidget = CustomButton(
    text: 'Custom Button',
    onTap: () => print('Custom button tapped!'),
  );
  customWidget.render();
  
  // 4. Mixins (used in Flutter for functionality)
  var animatedButton = AnimatedButton();
  animatedButton.startAnimation();
  animatedButton.stopAnimation();
  
  // 5. Enums (common for widget states)
  var loadingButton = LoadingButton(state: ButtonState.loading);
  loadingButton.display();
  
  // 6. Optional parameters with defaults
  var container = Container(
    width: 100,
    height: 200,
    // color defaults to 'white'
    // padding defaults to 0
  );
  container.display();
}

// 1. Named Parameters Pattern (like Flutter widgets)
class MyAppBar {
  final String title;
  final String backgroundColor;
  final bool showBackButton;
  
  // This is exactly how Flutter widgets work
  MyAppBar({
    required this.title,
    this.backgroundColor = 'white',
    this.showBackButton = false,
  });
  
  void display() {
    print('AppBar: $title, BG: $backgroundColor, Back: $showBackButton');
  }
}

// 2. Builder Pattern (used in Flutter)
class ButtonBuilder {
  String _text = '';
  String _color = 'blue';
  Function()? _onPressed;
  
  ButtonBuilder text(String text) {
    _text = text;
    return this;
  }
  
  ButtonBuilder color(String color) {
    _color = color;
    return this;
  }
  
  ButtonBuilder onPressed(Function() callback) {
    _onPressed = callback;
    return this;
  }
  
  Button build() {
    return Button(_text, _color, _onPressed);
  }
}

class Button {
  final String text;
  final String color;
  final Function()? onPressed;
  
  Button(this.text, this.color, this.onPressed);
  
  void display() {
    print('Button: $text, Color: $color');
    if (onPressed != null) {
      print('Button has click handler');
    }
  }
}

// 3. Inheritance Pattern (like StatelessWidget/StatefulWidget)
abstract class Widget {
  void render();
}

class CustomButton extends Widget {
  final String text;
  final Function()? onTap;
  
  CustomButton({required this.text, this.onTap});
  
  @override
  void render() {
    print('Rendering custom button: $text');
    if (onTap != null) {
      print('Button is interactive');
    }
  }
}

// 4. Mixins (used in Flutter for shared functionality)
mixin AnimationMixin {
  bool _isAnimating = false;
  
  void startAnimation() {
    _isAnimating = true;
    print('Animation started');
  }
  
  void stopAnimation() {
    _isAnimating = false;
    print('Animation stopped');
  }
  
  bool get isAnimating => _isAnimating;
}

class AnimatedButton with AnimationMixin {
  void tap() {
    if (isAnimating) {
      print('Button is animating, tap ignored');
    } else {
      print('Button tapped!');
    }
  }
}

// 5. Enums (common in Flutter for states)
enum ButtonState {
  idle,
  loading,
  disabled,
  pressed
}

class LoadingButton {
  final ButtonState state;
  
  LoadingButton({this.state = ButtonState.idle});
  
  void display() {
    switch (state) {
      case ButtonState.idle:
        print('Button: Ready to tap');
        break;
      case ButtonState.loading:
        print('Button: Loading...');
        break;
      case ButtonState.disabled:
        print('Button: Disabled');
        break;
      case ButtonState.pressed:
        print('Button: Currently pressed');
        break;
    }
  }
}

// 6. Optional Parameters with Defaults (very common in Flutter)
class Container {
  final double width;
  final double height;
  final String color;
  final double padding;
  
  Container({
    required this.width,
    required this.height,
    this.color = 'white',
    this.padding = 0.0,
  });
  
  void display() {
    print('Container: ${width}x$height, Color: $color, Padding: $padding');
  }
}

// 7. Callback Functions (used everywhere in Flutter)
class TextField {
  final Function(String)? onChanged;
  final Function()? onSubmitted;
  
  TextField({this.onChanged, this.onSubmitted});
  
  void simulateTyping(String text) {
    print('User typed: $text');
    onChanged?.call(text); // Safe call operator
  }
  
  void simulateSubmit() {
    print('User submitted form');
    onSubmitted?.call();
  }
}

// Usage example of callbacks
void demonstrateCallbacks() {
  var textField = TextField(
    onChanged: (text) => print('Text changed to: $text'),
    onSubmitted: () => print('Form submitted!'),
  );
  
  textField.simulateTyping('Hello');
  textField.simulateTyping('Hello World');
  textField.simulateSubmit();
}

// 8. Generic Types (used in Flutter for type safety)
class StateManager<T> {
  T _state;
  final List<Function(T)> _listeners = [];
  
  StateManager(this._state);
  
  T get state => _state;
  
  void setState(T newState) {
    _state = newState;
    for (var listener in _listeners) {
      listener(newState);
    }
  }
  
  void addListener(Function(T) listener) {
    _listeners.add(listener);
  }
}

// Usage of generic state manager
void demonstrateStateManager() {
  // Managing a counter state
  var counterManager = StateManager<int>(0);
  
  counterManager.addListener((count) {
    print('Counter updated: $count');
  });
  
  counterManager.setState(1);
  counterManager.setState(2);
  counterManager.setState(3);
  
  // Managing a user state
  var userManager = StateManager<String?>('');
  
  userManager.addListener((user) {
    print('User changed: ${user ?? "No user"}');
  });
  
  userManager.setState('John Doe');
  userManager.setState(null);
}
