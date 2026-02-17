import 'package:flutter/material.dart';
import 'package:searchbar_demo/logic/cubit/postData/post_data_cubit.dart';
import 'package:searchbar_demo/screens/home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider<PostDataCubit>(create: (_) => PostDataCubit())],

      child: MaterialApp(debugShowCheckedModeBanner: false, home: const Home()),
    );
  }
}
