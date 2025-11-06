// import 'dart:io';

// void main() {
//   stdout.write('💡 Enter feature name (e.g. auth, movies, todo): ');
//   final featureName = stdin.readLineSync()?.trim();
//   if (featureName == null || featureName.isEmpty) {
//     print('❌ Feature name cannot be empty.');
//     exit(0);
//   }

//   final directories = [
//     // 🧠 Feature folders
//     'lib/features/$featureName/data/datasources',
//     'lib/features/$featureName/data/models',
//     'lib/features/$featureName/data/repositories',
//     'lib/features/$featureName/domain/entities',
//     'lib/features/$featureName/domain/repositories',
//     'lib/features/$featureName/domain/usecases',
//     'lib/features/$featureName/presentation/bloc',
//     'lib/features/$featureName/presentation/pages',
//     'lib/features/$featureName/presentation/widgets',

//     // ⚙️ Core structure
//     'lib/core/error',
//     'lib/core/usecases',
//     'lib/core/utils',
//     'lib/core/network',
//     'lib/core/theme',
//     'lib/core/constants',
//     'lib/core/services',
//     'lib/injection_container',
//   ];

//   // Create folders
//   for (var dir in directories) {
//     final directory = Directory(dir);
//     if (!directory.existsSync()) {
//       directory.createSync(recursive: true);
//       print('✅ Created: $dir');
//     }
//   }

//   // Create example files
//   final exampleFiles = {
//     'lib/core/error/failures.dart': '''
// abstract class Failure {
//   final String message;
//   const Failure(this.message);
// }

// class ServerFailure extends Failure {
//   const ServerFailure(String message) : super(message);
// }

// class CacheFailure extends Failure {
//   const CacheFailure(String message) : super(message);
// }
// ''',
//     'lib/core/usecases/usecase.dart': '''
// import 'package:dartz/dartz.dart';
// import '../error/failures.dart';

// abstract class UseCase<Type, Params> {
//   Future<Either<Failure, Type>> call(Params params);
// }

// class NoParams {}
// ''',
//     'lib/core/network/network_info.dart': '''
// abstract class NetworkInfo {
//   Future<bool> get isConnected;
// }
// ''',
//     'lib/core/constants/app_strings.dart': '''
// class AppStrings {
//   static const appName = "My App";
// }
// ''',
//     'lib/injection_container/injection_container.dart': '''
// import 'package:get_it/get_it.dart';

// final sl = GetIt.instance;

// Future<void> init() async {
//   //! Core
//   // sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());
// }
// ''',
//   };

//   exampleFiles.forEach((path, content) {
//     final file = File(path);
//     if (!file.existsSync()) {
//       file.writeAsStringSync(content);
//       print('📄 Created: $path');
//     }
//   });

//   print(
//     '\n🎉 Clean Architecture structure for "$featureName" created successfully!',
//   );
// }

import 'dart:io';

void main() {
  stdout.write('💡 Enter feature name (e.g. auth, menu, payment): ');
  final featureName = stdin.readLineSync()?.trim();
  if (featureName == null || featureName.isEmpty) {
    print('❌ Feature name cannot be empty.');
    exit(0);
  }

  final dirs = [
    // Core patterns
    'lib/core/app_config.dart',
    'lib/core/auth/platform_auth.dart',
    'lib/core/auth/android_auth.dart',
    'lib/core/auth/ios_auth.dart',
    'lib/core/auth/auth_proxy.dart',
    'lib/core/payment/payment_strategy.dart',
    'lib/core/payment/payment_factory.dart',
    'lib/core/payment/payment_cubit.dart',
    'lib/core/drinks/drink_base.dart',
    'lib/core/drinks/drink_decorators.dart',
    'lib/core/drinks/drink_cache.dart',
    'lib/core/drinks/menu_composite.dart',
    'lib/core/commands/command.dart',
    'lib/core/commands/order_history.dart',
    'lib/core/commands/cart_memento.dart',
    'lib/core/chain/order.dart',
    'lib/core/chain/handlers.dart',
    'lib/core/printer/legacy_adapter.dart',
    'lib/core/builder/theme_builder.dart',

    // Presentation
    'lib/presentation/cubit/cart_cubit.dart',
    'lib/presentation/cubit/cart_state.dart',
    'lib/presentation/pages/home_page.dart',
  ];

  for (var path in dirs) {
    final file = File(path);
    file.createSync(recursive: true);
    final name = path.split('/').last.replaceAll('.dart', '');
    file.writeAsStringSync('// TODO: Implement $name\n');
    print('✅ Created $path');
  }

  // Example feature base folders (Clean Arch)
  final featureDirs = [
    'lib/features/$featureName/data',
    'lib/features/$featureName/domain',
    'lib/features/$featureName/presentation',
  ];

  for (var d in featureDirs) {
    Directory(d).createSync(recursive: true);
  }

  print('\n🎉 Folders + pattern files generated for "$featureName"!');
}
