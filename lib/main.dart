import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/product_viewmodel.dart'; // <--- Baru
import 'views/login_view.dart';
import 'views/home_view.dart'; // <--- Baru

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => ProductViewModel()), // <--- Daftarkan ViewModel Baru
      ],
      child: MaterialApp(
        title: 'TokoLokal Admin',
        debugShowCheckedModeBanner: false, // Menghilangkan tag debug (Syarat UAS No. 6e)
        theme: ThemeData(primarySwatch: Colors.teal),
        home: const AuthWrapper(),
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context);

    if (authViewModel.user == null) {
      return LoginView(); 
    } else {
      return const HomeView(); // <--- Jika sudah login, lempar ke HomeView yang asli
    }
  }
}