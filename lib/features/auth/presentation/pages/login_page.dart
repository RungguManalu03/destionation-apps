import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/login_header.dart';
import '../widgets/login_form.dart';
import '../../../../shared/widgets/logo_section.dart';
import '../../../../shared/utils/responsive_helper.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_state.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const HomePage()),
          );
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          final isMobile = ResponsiveHelper.isMobile(context);
          final isLoading = state is AuthLoading;

          if (isMobile) {
            return _buildMobileLayout(isLoading);
          } else {
            return _buildDesktopLayout(isLoading);
          }
        },
      ),
    );
  }

  Widget _buildMobileLayout(bool isLoading) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              LogoSection(
                width: 180,
                height: 100,
                logoPath: 'lib/assets/icons/erlangga.png',
              ),
              const SizedBox(height: 28),
              const LoginHeader(),
              const SizedBox(height: 28),
              LoginForm(onSubmit: () {}, isLoading: isLoading),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(bool isLoading) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              color: const Color(0xFF5C40CC).withOpacity(0.03),
              child: Center(
                child: LogoSection(
                  width: 220,
                  height: 140,
                  logoPath: 'lib/assets/icons/erlangga.png',
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const LoginHeader(),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: 400,
                    child: LoginForm(onSubmit: () {}, isLoading: isLoading),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
