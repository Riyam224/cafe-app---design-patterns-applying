# ☕ Smart Café — Flutter Design Patterns Showcase

An elegant dark-themed Flutter application that demonstrates **13+ Design Patterns** in a real-world smart café ordering and payment system. This project showcases professional architecture with native Android/iOS integration via MethodChannel.

![Smart Café App](screenshots/app.png)

---

## 📱 About The Project

Smart Café is an educational Flutter application that simulates a complete café ordering experience while demonstrating the practical implementation of software design patterns. The app features a beautiful dark theme, dynamic drink customization, multiple payment methods, and cross-platform native integrations.

### Key Features

- 🛒 **Dynamic Shopping Cart** - Add/remove items with real-time price calculation
- ☕ **Customizable Drinks** - Coffee and tea with dynamic add-ons (milk, sugar, cardamom)
- 💳 **Multiple Payment Methods** - Card, Digital Wallet, and Cryptocurrency support
- 🔐 **Biometric Authentication** - Native platform integration for secure payments
- 🖨️ **Legacy Printer Adapter** - Simulated invoice printing via native code
- ↩️ **Undo/Redo** - Command pattern implementation for cart operations
- 🎨 **Elegant Dark UI** - Beautiful Material Design with custom theming
- 🔄 **Reactive State Management** - BLoC/Cubit pattern for clean architecture

---

## 🧠 Design Patterns Implemented

This project demonstrates 13+ design patterns in real production code:

| Pattern | Location | Purpose | Implementation |
|---------|----------|---------|-----------------|
| **Singleton** | `core/app_config.dart` | Global app configuration | Ensures single instance of AppConfig |
| **Builder** | `core/builder/theme_builder.dart` | Dynamic theme construction | Fluent API for customizable ThemeData |
| **Decorator** | `core/drinks/drink_decorators.dart` | Add drink extras dynamically | `WithMilk`, `WithSugar`, `WithCardamom` wrapper classes |
| **Strategy** | `core/payment/payment_strategy.dart` | Multiple payment algorithms | `CardPayment`, `WalletPayment`, `CryptoPayment` |
| **Factory** | `core/payment/payment_factory.dart` | Create payment strategies | `PaymentFactory.create(type)` |
| **Adapter** | `core/printer/legacy_adapter.dart` | Bridge to legacy systems | MethodChannel to native Android/iOS printer |
| **Bridge** | `core/auth/` | Platform abstraction | Separate Android/iOS authentication implementations |
| **Command** | `core/commands/command.dart` | Encapsulate requests | `AddItemCommand` with execute/undo methods |
| **Memento** | `core/commands/order_history.dart` | Save/restore state | `OrderHistory` maintains command history stack |
| **Proxy** | `core/auth/auth_proxy.dart` | Control service access | Permission and connectivity checks |
| **Chain of Responsibility** | `core/chain/handlers.dart` | Sequential processing | Stock → Payment → Receipt handlers |
| **Flyweight** | `core/drinks/drink_cache.dart` | Memory optimization | Reuses drink instances via intelligent caching |
| **Observer** | `presentation/cubit/` | Reactive updates | BLoC/Cubit pattern with state streams |

### Pattern Usage Examples

#### Decorator Pattern (Drink Customization)
```dart
Drink myDrink = Coffee();
myDrink = WithMilk(myDrink);
myDrink = WithSugar(myDrink);
myDrink = WithCardamom(myDrink);
// Total cost calculated dynamically: base + all decorators
```

#### Strategy Pattern (Payment Processing)
```dart
PaymentStrategy payment = PaymentFactory.create(PaymentType.card);
payment.pay(totalAmount); // Executes card-specific payment logic
```

#### Chain of Responsibility (Order Processing)
```dart
StockHandler()
  .setNext(PaymentHandler())
  .setNext(PrintReceiptHandler())
  .handle(order);
```

---

## 🏗️ Project Architecture

### Clean Architecture Layers

```
┌─────────────────────────────────────────────────┐
│           Presentation Layer                    │
│  • home_page.dart (UI)                         │
│  • cart_cubit.dart (State Management)          │
│  • payment_cubit.dart (Payment State)          │
└─────────────────────────────────────────────────┘
                      ↓
┌─────────────────────────────────────────────────┐
│         Business Logic Layer (Core)             │
│  • Design Pattern Implementations              │
│  • Payment Strategies                          │
│  • Authentication Services                     │
│  • Order Processing Chain                      │
└─────────────────────────────────────────────────┘
                      ↓
┌─────────────────────────────────────────────────┐
│              Data Layer                         │
│  • Platform Channels (MethodChannel)           │
│  • Native Android/iOS Integration              │
│  • Local Storage (SharedPreferences)           │
└─────────────────────────────────────────────────┘
```

### Project Structure

```
lib/
├── main.dart                          # App entry point with BlocProviders
│
├── core/                              # Core business logic & patterns
│   ├── app_config.dart               # Singleton - Global configuration
│   │
│   ├── auth/                         # Authentication patterns
│   │   ├── platform_auth.dart        # Abstract auth interface
│   │   ├── android_auth.dart         # Android implementation (Adapter)
│   │   ├── ios_auth.dart             # iOS implementation (Adapter)
│   │   └── auth_proxy.dart           # Proxy - Access control
│   │
│   ├── builder/
│   │   └── theme_builder.dart        # Builder - Dynamic themes
│   │
│   ├── chain/                        # Chain of Responsibility
│   │   ├── handlers.dart             # Handler chain implementations
│   │   └── order.dart                # Order data model
│   │
│   ├── commands/                     # Command & Memento
│   │   ├── command.dart              # Command interface & implementations
│   │   ├── order_history.dart        # Memento - Undo/redo stack
│   │   └── cart_memento.dart         # Cart state snapshots
│   │
│   ├── drinks/                       # Decorator & Flyweight
│   │   ├── drink_base.dart           # Base drink interface
│   │   ├── drink_decorators.dart     # Decorator implementations
│   │   └── drink_cache.dart          # Flyweight - Instance caching
│   │
│   └── payment/                      # Strategy & Factory
│       ├── payment_strategy.dart      # Strategy interface & implementations
│       ├── payment_factory.dart       # Factory pattern
│       ├── payment_cubit.dart         # State management (Observer)
│       └── payment_state.dart         # State definitions
│
└── presentation/                      # UI Layer
    ├── pages/
    │   └── home_page.dart            # Main interface
    │
    └── cubit/                        # State management
        ├── cart_cubit.dart           # Cart operations
        └── cart_state.dart           # Cart state model
```

---

## 🔌 Native Platform Integration

### Android Integration (Kotlin)

The app uses **MethodChannel** to communicate with native Android code in [MainActivity.kt](android/app/src/main/kotlin/com/example/smart_cafe_design_patterns/MainActivity.kt):

```kotlin
class MainActivity : FlutterActivity() {
    private val AUTH_CHANNEL = "smart_cafe/auth"
    private val PRINTER_CHANNEL = "legacy_printer"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Biometric Authentication Channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, AUTH_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "authenticate") {
                    val reason = call.argument<String>("reason")
                    println("🔐 Simulating Biometric auth: $reason")
                    result.success(true)
                } else result.notImplemented()
            }

        // Legacy Printer Channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, PRINTER_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "print_old") {
                    val text = call.argument<String>("text")
                    println("🖨️ Old Printer Output: $text")
                    result.success(null)
                } else result.notImplemented()
            }
    }
}
```

### iOS Integration (Swift)

For iOS devices, [AppDelegate.swift](ios/Runner/AppDelegate.swift) handles the same MethodChannel calls:

```swift
let authChannel = FlutterMethodChannel(
    name: "smart_cafe/auth",
    binaryMessenger: controller.binaryMessenger
)

authChannel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
    if call.method == "authenticate" {
        print("🔐 Simulating Biometric auth on iOS")
        result(true)
    } else {
        result(FlutterMethodNotImplemented)
    }
}
```

---

## 💳 Payment Flow Architecture

The payment system demonstrates multiple design patterns working together:

```
1. User selects payment method (UI)
        ↓
2. PaymentFactory creates strategy [Factory Pattern]
        ↓
3. PaymentCubit manages state [Observer Pattern]
        ↓
4. User taps "Pay Now"
        ↓
5. AuthProxy checks permissions [Proxy Pattern]
        ↓
6. PlatformAuth authenticates user [Bridge/Adapter Pattern]
        ↓
7. Chain of handlers processes order [Chain of Responsibility]
        ├─ StockHandler (validate inventory)
        ├─ PaymentHandler (execute payment strategy)
        └─ PrintReceiptHandler (print via adapter)
        ↓
8. LegacyPrinterAdapter invokes native code [Adapter Pattern]
        ↓
9. Cart cleared, success message shown
```

---

## 🛠️ Technologies & Dependencies

### Flutter & Dart
- **Flutter SDK**: 3.x (^3.9.2)
- **Dart**: Latest with null safety
- **Material Design**: Material 3 components

### State Management
- **flutter_bloc** (^8.1.3) - BLoC/Cubit reactive state management
- **equatable** (^2.0.5) - Value equality for state objects

### Storage & Data
- **shared_preferences** (^2.2.2) - Local key-value storage

### Native Integration
- **MethodChannel** (Built-in) - Flutter ↔ Native communication
- **Kotlin** - Android native implementation
- **Swift** - iOS native implementation

### Code Quality
- **flutter_lints** (^5.0.0) - Dart linting rules
- **Null Safety** - Full null safety enabled
- **Clean Architecture** - Separation of concerns

### Platform Support
✅ Android
✅ iOS
✅ Web
✅ macOS
✅ Linux
✅ Windows

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.9.2 or higher
- Dart SDK
- Android Studio / Xcode (for mobile development)
- Git

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd smart_cafe_design_patterns
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

4. **Build for production**
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web
```

---

## 📖 Usage Guide

### Adding Items to Cart

1. Select a drink type (Coffee or Tea)
2. Choose add-ons using checkboxes (Milk, Sugar, Cardamom)
3. Tap "Add to Cart"
4. View updated cart and total price

### Making a Payment

1. Select payment method from dropdown (Card/Wallet/Crypto)
2. Review cart items and total
3. Tap "Pay Now" button
4. Biometric authentication will be simulated
5. Order processes through handler chain
6. Invoice printed via legacy printer adapter
7. Cart clears on successful payment

### Undo Last Action

- Tap the "Undo Last" button to remove the most recent item added to cart
- Uses Command and Memento patterns for operation history

---

## 🎓 Learning Outcomes

This project demonstrates:

### Software Design Principles
- **SOLID Principles** - Single responsibility, Open/closed, etc.
- **DRY** (Don't Repeat Yourself)
- **Separation of Concerns**
- **Dependency Injection**

### Design Patterns in Practice
- **Creational Patterns**: Singleton, Factory, Builder
- **Structural Patterns**: Adapter, Bridge, Decorator, Flyweight, Proxy
- **Behavioral Patterns**: Strategy, Command, Chain of Responsibility, Memento, Observer

### Flutter Best Practices
- State management with BLoC/Cubit
- Clean architecture with layered structure
- Platform channel integration
- Reactive programming with streams
- Custom theming and UI components

### Cross-Platform Development
- Dart ↔ Kotlin communication (Android)
- Dart ↔ Swift communication (iOS)
- MethodChannel usage and error handling
- Platform-specific implementations

---

## 🔍 Code Highlights

### Pattern Implementation Quality

Each design pattern is implemented with:
- Clear separation from other patterns
- Real-world applicability
- Comprehensive comments (Arabic)
- Production-ready code quality
- Easy-to-understand structure

### State Management Flow

```dart
// Reactive UI updates via BLoC
BlocBuilder<CartCubit, CartState>(
  builder: (context, state) {
    return ListView.builder(
      itemCount: state.items.length,
      itemBuilder: (context, index) {
        return CartItemWidget(item: state.items[index]);
      },
    );
  },
)
```

### Decorator Pattern in Action

```dart
// Base drink
Drink coffee = Coffee(); // 10 SAR

// Add decorators dynamically
coffee = WithMilk(coffee);      // +2 SAR
coffee = WithSugar(coffee);     // +1 SAR
coffee = WithCardamom(coffee);  // +3 SAR

print(coffee.cost);        // 16 SAR
print(coffee.description); // "Coffee with Milk, Sugar, Cardamom"
```

---

## 🧪 Testing Strategy

### Recommended Test Coverage

1. **Unit Tests**
   - Payment strategy calculations
   - Decorator cost additions
   - Factory creation logic
   - Command execute/undo operations

2. **Widget Tests**
   - Cart UI updates
   - Payment method selection
   - Button interactions
   - State changes

3. **Integration Tests**
   - Full payment flow
   - Authentication process
   - Order handler chain
   - Native platform calls

---

## 📊 Performance Considerations

### Optimizations Implemented

- **Flyweight Pattern** - Reduces memory by caching drink instances
- **Lazy Initialization** - Singleton created only when needed
- **Immutable States** - Prevents unnecessary rebuilds
- **const Constructors** - Compile-time constants for widgets
- **Efficient State Management** - BLoC prevents widget tree rebuilds

---

## 🔮 Future Enhancements

### Planned Features

1. **Real Authentication** - Integrate `local_auth` package for actual Face ID/Touch ID
2. **Bluetooth Printer** - Real printer hardware integration
3. **Firebase Integration** - Analytics, Crashlytics, Remote Config
4. **Order History** - SQLite/Firebase database for past orders
5. **Internationalization** - Arabic/English language toggle (i18n)
6. **Animations** - Smooth transitions and micro-interactions
7. **Unit Tests** - Comprehensive test coverage
8. **API Integration** - Real backend for live orders
9. **Push Notifications** - Order status updates
10. **Loyalty Program** - Points and rewards system

### Potential Pattern Additions

- **Template Method** - Order processing workflow
- **Visitor** - Order item calculations
- **State Pattern** - Order lifecycle management
- **Mediator** - Component communication

---

## 🤝 Contributing

Contributions are welcome! This project serves as an educational resource for learning design patterns in Flutter.

### How to Contribute

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Contribution Guidelines

- Follow existing code style and architecture
- Add comments explaining design pattern usage
- Update README if adding new patterns
- Ensure all patterns are production-quality
- Test on both Android and iOS

---

## 📝 License

This project is created for educational purposes to demonstrate design pattern implementation in Flutter applications.

---

## 👨‍💻 Author

**Riyam**
Full-Stack Developer (Flutter × Django)
Passionate about clean architecture, design patterns, and elegant solutions.

---

## 🙏 Acknowledgments

- Flutter team for excellent documentation
- Design Patterns community for educational resources
- Gang of Four (GoF) for foundational design patterns
- BLoC library maintainers for state management tools

---

## 📚 Resources

### Design Patterns
- [Refactoring Guru - Design Patterns](https://refactoring.guru/design-patterns)
- [Gang of Four (GoF) Book](https://en.wikipedia.org/wiki/Design_Patterns)
- [Flutter Design Patterns](https://flutter.dev/docs/development/data-and-backend/state-mgmt/options)

### Flutter Documentation
- [Flutter Official Docs](https://flutter.dev/docs)
- [BLoC Library](https://bloclibrary.dev/)
- [Platform Channels](https://flutter.dev/docs/development/platform-integration/platform-channels)

### Best Practices
- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Flutter Best Practices](https://flutter.dev/docs/testing/best-practices)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

---

## 📧 Contact & Support

For questions, suggestions, or collaboration:
- Open an issue on GitHub
- Submit a pull request
- Share your experience using this project

---

<div align="center">

**Built with ❤️ using Flutter**

*Demonstrating that clean architecture and design patterns
make complex applications maintainable and elegant*

⭐ Star this repository if you found it helpful!

</div>
