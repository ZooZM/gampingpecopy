import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gamingpe/featurs/auth/domain/entities/user_entity.dart';
import 'package:gamingpe/featurs/home/presentation/manager/home_cubit.dart';
import 'package:gamingpe/featurs/profile/presentation/widgets/profile_body.dart';
import 'package:gamingpe/injection_contanier.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(sl(), sl(), UserLoginModel()),
      child: const ProfileBody(),
    );
  }
}
