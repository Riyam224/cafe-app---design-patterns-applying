import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/cubit/cart_cubit.dart';
import 'core/payment/payment_cubit.dart';

void main() {
  runApp(const SmartCafeApp());
}

class SmartCafeApp extends StatelessWidget {
  const SmartCafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CartCubit()),
        BlocProvider(create: (_) => PaymentCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Smart Café',
        theme: ThemeData.dark(),
        home: const HomePage(),
      ),
    );
  }
}
