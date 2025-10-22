import 'package:flutter/material.dart';

import '../../data/Services/api_caller.dart';
import '../../data/utils/urls.dart';
import '../widgets/screen_background.dart';
import '../widgets/snack_bar_message.dart';

class ProfileScreen extends StatefulWidget {
  static const String name = '/profile';
  final String email;

  const ProfileScreen({super.key, required this.email});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _profileInProgress = false;
  Map<String, dynamic>? _profileData;

  @override
  void initState() {
    super.initState();
    _profileDetails();
  }

  Future<void> _profileDetails() async {
    _profileInProgress = true;
    setState(() {});


    final ApiResponse response = await ApiCaller.getRequest(
      url: '${Urls.profileUrls}/${widget.email}',
    );

    if (response.isSuccess && response.responseData['status'] == 'success') {
      _profileData = response.responseData['data'];
    } else {
      showSnackBarMessage(context, response.errorMessage!);
    }

    _profileInProgress = false;
    setState(() {});
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: ScreenBackground(
          child: _profileInProgress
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
        ),
      ),
    );
  }
}
