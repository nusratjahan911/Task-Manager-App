import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/ui/controller/profile_details_provider.dart';
import '../widgets/screen_background.dart';


class ProfileScreen extends StatefulWidget {
  static const String name = '/profile';
  final String email;

  const ProfileScreen({super.key, required this.email});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  Map<String, dynamic>? _profileData;

  @override
  void initState() {
    super.initState();
    Provider.of<ProfileDetailsProvider>(context, listen: false)
        .fetchProfileDetails(widget.email);
  }

  // Future<void> _profileDetails() async {
  //   bool isSuccess = await context.read<ProfileDetailsProvider>().fetchProfileDetails();
  //
  //   if (isSuccess) {
  //    return ;
  //   } else {
  //     showSnackBarMessage(context, context.read<ProfileDetailsProvider>().errorMessage!);
  //   }
  //
  // }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: Consumer<ProfileDetailsProvider>(
          builder: (context,ProfileDetailsProvider,_) {
            return ScreenBackground(
              child: ProfileDetailsProvider.profileInProgress
                  ? const Center(child: CircularProgressIndicator())
                  : _profileData == null
                  ? const Center(child: Text('No profile data available'))
                  : Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: _profileData!['profilePhoto'] != null
                          ? NetworkImage(_profileData!['profilePhoto'])
                          : null,
                      child: _profileData!['profilePhoto'] == null
                          ? const Icon(Icons.person, size: 50)
                          : null,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Name: ${_profileData!['name'] ?? '-'}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Email: ${_profileData!['email'] ?? '-'}',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Phone: ${_profileData!['phone'] ?? '-'}',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Address: ${_profileData!['address'] ?? '-'}',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            );
          }
        ),
      ),
    );
  }
}
