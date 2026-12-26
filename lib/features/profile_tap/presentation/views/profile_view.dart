import 'package:examy_app/features/auth/logout/presentation/cubit/logout_cubit/logout_view_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../config/di/di.dart';
import '../view_models/profile_cubit/profile_cubit.dart';
import '../view_models/profile_cubit/profile_events.dart';
import 'widgets/profile_view_body.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              getIt<ProfileCubit>()..doIntent(LoadUserProfile()),
        ),
        BlocProvider(create: (context) => getIt<LogoutViewModel>()),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: const ProfileViewBody(),
      ),
    );
  }
}
