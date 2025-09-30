import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

/// `FormState` is a class that represents the state of the form.
/// It extends `Equatable` to allow for easy comparison of states.
///
/// It holds all the data related to the form fields (name, email, password, confirmPassword),
/// as well as the status of the form (isSubmitting, isSuccess) and any error messages.
///
/// The `copyWith` method is used to create a new instance of `FormState` with updated values,
/// which is a common pattern in immutable state management.
/// Getter methods like `isValid`, `nameError`, `emailError`, etc., provide validation logic for the form fields.
class FormState extends Equatable {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;
  final bool isSubmitting;
  final bool isSuccess;
  final String? errorMessage;

  const FormState({
    this.name = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.isSubmitting = false,
    this.isSuccess = false,
    this.errorMessage,
  });

  /// `copyWith` is a common pattern in immutable state management.
  /// It creates a new instance of `FormState` with some updated values.
  ///
  /// Parameters:
  /// - `name`: The new value for the name field. If null, the current value is used.
  /// - `email`: The new value for the email field. If null, the current value is used.
  /// - `password`: The new value for the password field. If null, the current value is used.
  /// - `confirmPassword`: The new value for the confirmPassword field. If null, the current value is used.
  /// - `isSubmitting`: The new value for the isSubmitting flag. If null, the current value is used.
  /// - `isSuccess`: The new value for the isSuccess flag. If null, the current value is used.
  /// - `errorMessage`: The new value for the errorMessage. This can be null.
  ///
  /// Returns a new `FormState` instance.
  FormState copyWith({
    String? name,
    String? email,
    String? password,
    String? confirmPassword,
    bool? isSubmitting,
    bool? isSuccess,
    String? errorMessage,
  }) {
    // existing value check korbe
    return FormState(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSuccess: isSuccess ?? this.isSuccess,
      errorMessage: errorMessage,
    );
  }

  bool get isValid {
    return name.isNotEmpty &&
        email.isNotEmpty &&
        password.isNotEmpty &&
        confirmPassword.isNotEmpty &&
        password == confirmPassword;
  }

  String? get nameError {
    if (name.isEmpty) return 'Name is required';
    if (name.length < 2) return 'Name must be at least 2 characters';
    return null;
  }

  String? get emailError {
    if (email.isEmpty) return 'Email is required';
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? get passwordError {
    if (password.isEmpty) return 'Password is required';
    if (password.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  String? get confirmPasswordError {
    if (confirmPassword.isEmpty) return 'Please confirm your password';
    if (password != confirmPassword) return 'Passwords do not match';
    return null;
  }
/*
List<Object?>: এটি getter মেথডটির রিটার্ন টাইপ (return type)।•List: এর মানে হলো, মেথডটি একটি লিস্ট রিটার্ন করবে। লিস্ট হলো আইটেমগুলোর একটি ক্রমসহ (ordered) সংগ্রহ।•Object?: এটি লিস্টের ভিতরের আইটেমগুলোর টাইপ।•Object: Dart-এ Object হলো null ছাড়া অন্য সব অবজেক্টের মূল ক্লাস (base class)। অর্থাৎ, যেকোনো ধরনের ডেটা এখানে থাকতে পারে।•?: প্রশ্নবোধক চিহ্নটি নির্দেশ করে যে লিস্টের আইটেমগুলো null ও হতে পারে। সুতরাং, এই লিস্টে যেকোনো ধরনের অবজেক্ট অথবা null মান থাকতে পারে।•get props: এটি props নামে একটি getter মেথড ডিক্লেয়ার করে।•get: এই কিওয়ার্ডটি নির্দেশ করে যে props একটি getter। Getter হলো বিশেষ ধরনের মেথড যা কোনো অবজেক্টের প্রোপার্টি (property) পড়ার সুযোগ দেয়। আপনি এটি একটি সাধারণ ফিল্ডের (field) মতো করেই ব্যবহার করতে পারবেন,
কোনো রকম ব্র্যাকেট বা প্রথম বন্ধনী (()) ছাড়াই (যেমন: myObject.props)।
[name, email, password, confirmPassword, isSubmitting, isSuccess, errorMessage]: এটি একটি লিস্ট লিটারাল (list literal)। এটি একটি নতুন লিস্ট তৈরি করে, যার মধ্যে name, email, password, confirmPassword, isSubmitting, isSuccess, এবং errorMessage ভ্যারিয়েবলগুলোর বর্তমান মানগুলো থাকে। ধরে নেওয়া হচ্ছে যে এই ভ্যারিয়েবলগুলো একই ক্লাসের মধ্যে অথবা সেই স্কোপের (scope) মধ্যে ডিফাইন্ড (defined) আছে যেখানে এই props getter-টি লেখা হয়েছে।উদ্দেশ্য এবং সাধারণ ব্যবহার (সাধারণত equatable প্যাকেজের সাথে দেখা যায়):এই props getter-টি Dart-এ একটি খুবই প্রচলিত প্যাটার্ন, বিশেষ করে যখন আপনি এমন ক্লাস নিয়ে কাজ করেন যেগুলোকে তাদের মেমরি রেফারেন্সের (memory reference)
পরিবর্তে তাদের প্রোপার্টিগুলোর মানের উপর ভিত্তি করে তুলনা করতে
চান (value-based equality)।equatable প্যাকেজটি এই কাজের জন্য খুবই জনপ্রিয়।
যখন আপনি এই প্যাকেজের Equatable ক্লাসটিকে এক্সটেন্ড (extend) করেন,
তখন আপনি এই props getter-টিকে ওভাররাইড (override) করেন এবং সেই
প্রোপার্টিগুলোর একটি লিস্ট রিটার্ন করেন যেগুলোকে দুটি অবজেক্ট সমান কিনা তা
নির্ধারণ করার সময় বিবেচনা করা উচিত।সংক্ষেপে, এই কোডটি props নামে একটি
getter ডিফাইন করে যা বিভিন্ন ইনস্ট্যান্স ভ্যারিয়েবলের (instance variables) বর্তমান
মানগুলোর একটি লিস্ট রিটার্ন করে। এটি প্রায়শই অবজেক্টগুলোর মান-ভিত্তিক সমতা
 (value-based equality) বাস্তবায়নের জন্য ব্যবহৃত হয়, এবং
 এটি equatable-এর মতো প্যাকেজগুলোর সাথে যুক্ত থাকে।

 */
  @override
  List<Object?> get props => [
    name,
    email,
    password,
    confirmPassword,
    isSubmitting,
    isSuccess,
    errorMessage,
  ];
}

// Form Cubit
class FormCubit extends Cubit<FormState> {
  FormCubit() : super(const FormState());

  void updateName(String name) {
    emit(state.copyWith(name: name, errorMessage: null));
  }

  void updateEmail(String email) {
    emit(state.copyWith(email: email, errorMessage: null));
  }

  void updatePassword(String password) {
    emit(state.copyWith(password: password, errorMessage: null));
  }

  void updateConfirmPassword(String confirmPassword) {
    emit(state.copyWith(confirmPassword: confirmPassword, errorMessage: null));
  }

  void submitForm() async {
    if (!state.isValid) {
      emit(state.copyWith(errorMessage: 'Please fix the errors above'));
      return;
    }

    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Simulate success
      emit(state.copyWith(isSubmitting: false, isSuccess: true));

      // Reset form after 3 seconds
      Future.delayed(const Duration(seconds: 3), () {
        resetForm();
      });
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: 'An error occurred. Please try again.',
        ),
      );
    }
  }

  void resetForm() {
    emit(const FormState());
  }
}

class FormHandlingScreen extends StatelessWidget {
  const FormHandlingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('05. Form Handling with Cubit'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: BlocProvider(
        create: (context) => FormCubit(),
        child: BlocBuilder<FormCubit, FormState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'User Registration Form',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Success Message
                  if (state.isSuccess)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.green),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green),
                          SizedBox(width: 8),
                          Text(
                            'Registration successful!',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                  if (state.isSuccess) const SizedBox(height: 16),

                  // Error Message
                  if (state.errorMessage != null)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error, color: Colors.red),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              state.errorMessage!,
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ),

                  if (state.errorMessage != null) const SizedBox(height: 16),

                  // Form Fields
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          // Name Field
                          _buildTextField(
                            label: 'Full Name',
                            value: state.name,
                            onChanged: (value) {
                              context.read<FormCubit>().updateName(value);
                            },
                            errorText: state.nameError,
                            icon: Icons.person,
                          ),

                          const SizedBox(height: 16),

                          // Email Field
                          _buildTextField(
                            label: 'Email',
                            value: state.email,
                            onChanged: (value) {
                              context.read<FormCubit>().updateEmail(value);
                            },
                            errorText: state.emailError,
                            icon: Icons.email,
                            keyboardType: TextInputType.emailAddress,
                          ),

                          const SizedBox(height: 16),

                          // Password Field
                          _buildTextField(
                            label: 'Password',
                            value: state.password,
                            onChanged: (value) {
                              context.read<FormCubit>().updatePassword(value);
                            },
                            errorText: state.passwordError,
                            icon: Icons.lock,
                            isPassword: true,
                          ),

                          const SizedBox(height: 16),

                          // Confirm Password Field
                          _buildTextField(
                            label: 'Confirm Password',
                            value: state.confirmPassword,
                            onChanged: (value) {
                              context.read<FormCubit>().updateConfirmPassword(
                                value,
                              );
                            },
                            errorText: state.confirmPasswordError,
                            icon: Icons.lock_outline,
                            isPassword: true,
                          ),

                          const SizedBox(height: 24),

                          // Submit Button
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed:
                                  state.isSubmitting || !state.isValid
                                      ? null
                                      : () {
                                        context.read<FormCubit>().submitForm();
                                      },
                              child:
                                  state.isSubmitting
                                      ? const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Text('Submitting...'),
                                        ],
                                      )
                                      : const Text('Submit'),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Reset Button
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: OutlinedButton(
                              onPressed: () {
                                context.read<FormCubit>().resetForm();
                              },
                              child: const Text('Reset Form'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String value,
    required Function(String) onChanged,
    String? errorText,
    required IconData icon,
    TextInputType? keyboardType,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: Icon(icon),
            border: const OutlineInputBorder(),
            errorText: errorText,
          ),
          onChanged: onChanged,
          keyboardType: keyboardType,
          obscureText: isPassword,
        ),
      ],
    );
  }
}
