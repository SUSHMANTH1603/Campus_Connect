import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // State management for the two-step flow
  bool _isEmailVerified = false;
  String _errorMessage = '';
  String _welcomeMessage = '';
  String _userEmailForLogin = '';

  late FocusNode _passwordFocusNode;

  @override
  void initState() {
    super.initState();
    _passwordFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _passwordFocusNode.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handlePrimaryAction() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_isEmailVerified) {
      // Step 1: Verify Email
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final userInfo = await authProvider.checkEmailExists(_emailController.text.trim());

      if (userInfo != null) {
        setState(() {
          _isEmailVerified = true;
          _userEmailForLogin = _emailController.text.trim();
          // **CHANGE:** Simplified the welcome message
          _welcomeMessage = 'Hello, ${userInfo['name']}!';
          _errorMessage = '';
        });
        // Animate focus to the password field
        _passwordFocusNode.requestFocus();
      } else {
        setState(() {
          _errorMessage = 'This email is not registered with the college.';
        });
      }
    } else {
      // Step 2: Perform Login
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final error = await authProvider.login(_userEmailForLogin, _passwordController.text.trim());

      if (error != null && mounted) {
        setState(() {
          _errorMessage = error;
        });
      }
    }
  }

  void _resetFlow() {
    setState(() {
      _isEmailVerified = false;
      _welcomeMessage = '';
      _errorMessage = '';
      _passwordController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.school_rounded, size: 80, color: Color(0xFF6A5AE0)),
                const SizedBox(height: 16),
                Text(
                  'Campus Connect',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 40),

                // --- Email Field ---
                TextFormField(
                  controller: _emailController,
                  enabled: !_isEmailVerified,
                  decoration: const InputDecoration(
                    labelText: 'College Email Address',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) => (value == null || !value.contains('@')) ? 'Enter a valid email' : null,
                ),
                const SizedBox(height: 16),

                // --- Animated Welcome/Password Section ---
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(opacity: animation, child: SizeTransition(sizeFactor: animation, child: child));
                  },
                  child: _isEmailVerified ? _buildPasswordSection() : const SizedBox.shrink(),
                ),

                // --- Animated Error Message ---
                if (_errorMessage.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      _errorMessage,
                      style: const TextStyle(color: Colors.redAccent, fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  ),

                const SizedBox(height: 24),

                // --- Animated Primary Button ---
                authProvider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                  onPressed: _handlePrimaryAction,
                  child: Text(_isEmailVerified ? 'LOGIN' : 'VERIFY EMAIL'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordSection() {
    return Column(
      key: const ValueKey('password_section'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            _welcomeMessage,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _passwordController,
          focusNode: _passwordFocusNode,
          obscureText: true,
          decoration: InputDecoration(
              labelText: 'Password',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton( // Back button
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: _resetFlow,
                tooltip: 'Change Email',
              )
          ),
          validator: (value) => (value == null || value.isEmpty) ? 'Enter your password' : null,
        ),
      ],
    );
  }
}

