import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'data/repositories/spend_repository_impl.dart';
import 'domain/usecases/get_spend_summary.dart';
import 'presentation/screens/spend_summary_screen.dart';
import 'presentation/viewmodel/spend_summary_viewmodel.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SpendSummaryViewModel(
            GetSpendSummary(SpendRepositoryImpl()),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Spend Summary',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'SF Pro Display',
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6C63FF),
            brightness: Brightness.light,
          ),
          cardColor: Colors.white,
          scaffoldBackgroundColor: const Color(0xFFF7F8FC),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFF7F8FC),
            elevation: 0,
            scrolledUnderElevation: 0,
          ),
        ),
        home: const SpendSummaryScreen(),
      ),
    );
  }
}
