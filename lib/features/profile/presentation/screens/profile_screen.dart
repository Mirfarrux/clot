import 'dart:io';

import 'package:clot/features/auth/presentation/screens/login_screen.dart';
import 'package:clot/features/profile/domain/entities/user_entity.dart';
import 'package:clot/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  bool _isEditing = false;

  File? _pickedImage;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      context.read<ProfileBloc>().add(LoadProfile(uid));
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoaded) {
                return IconButton(
                  icon: Icon(_isEditing ? Icons.close : Icons.edit),
                  onPressed: () {
                    setState(() {
                      _isEditing = !_isEditing;
                      _nameController.text = state.user.name;
                    });
                  },
                );
              }
              return const SizedBox();
            },
          ),
        ],
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          } else if (state is ProfileLoaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Profile updated successfully")),
            );
            setState(() {
              _isEditing = false;
            });
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProfileLoaded) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: _isEditing
                        ? () async {
                            final pickedFile = await _picker.pickImage(
                              source: ImageSource.gallery,
                            );
                            if (pickedFile != null) {
                              setState(() {
                                _pickedImage = File(pickedFile.path);
                              });
                            }
                          }
                        : null,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: _pickedImage != null
                          ? FileImage(_pickedImage!)
                          : (state.user.photoUrl != null &&
                                state.user.photoUrl!.isNotEmpty)
                          ? NetworkImage(state.user.photoUrl!)
                          : null as ImageProvider?,
                      child:
                          (_pickedImage == null &&
                              (state.user.photoUrl == null ||
                                  state.user.photoUrl!.isEmpty))
                          ? const Icon(Icons.person, size: 50)
                          : null,
                    ),
                  ),

                  const SizedBox(height: 20),
                  _isEditing
                      ? TextField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: "Name",
                            border: OutlineInputBorder(),
                          ),
                        )
                      : Text(
                          state.user.name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                  const SizedBox(height: 16),
                  Text(
                    state.user.email,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const Spacer(),
                  if (_isEditing)
                    ElevatedButton(
                      onPressed: () {
                        final updatedUser = UserEntity(
                          id: state.user.id,
                          name: _nameController.text,
                          email: state.user.email,
                          photoUrl: _pickedImage?.path ?? state.user.photoUrl,
                        );
                        context.read<ProfileBloc>().add(
                          EditProfile(updatedUser),
                        );
                      },
                      child: const Text("Save"),
                    ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
