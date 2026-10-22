import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

import 'presentation/property_presenter.dart';
import 'repository/property_repository.dart';
import 'repository/property_repository_dummy_impl.dart';
import 'ui/screens/property_list_screen.dart';

final GetIt getIt = GetIt.instance;

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  getIt.registerLazySingleton<PropertyRepository>(
    () => PropertyRepositoryDummyImpl(),
  );

  runApp(
    ChangeNotifierProvider<PropertyPresenter>(
      create: (_) => PropertyPresenter(getIt<PropertyRepository>()),
      child: const RealEstateApp(),
    ),
  );
}

class RealEstateApp extends StatelessWidget {
  const RealEstateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agence immobilière',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const PropertyListScreen(),
    );
  }
}
