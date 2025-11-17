import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../utils/constants.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback onThemeToggle;
  
  const ProfileScreen({Key? key, required this.onThemeToggle}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final UserModel _user = UserModel.currentUser;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          SliverToBoxAdapter(
            child: Column(
              children: [
                // Profile Header
                Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  child: Column(
                    children: [
                      // Profile Picture centered
                      Center(
                        child: CircleAvatar(
                          radius: 45,
                          backgroundImage: NetworkImage(_user.profileImage),
                        ),
                      ),
                      
                      const SizedBox(height: AppConstants.paddingMedium),
                      
                      // Username
                      Text(
                        _user.username,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      
                      const SizedBox(height: AppConstants.paddingSmall),
                      
                      // Bio
                      Text(
                        _user.bio,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: AppConstants.fontMedium,
                          color: AppConstants.greyText,
                        ),
                      ),
                      
                      const SizedBox(height: AppConstants.paddingLarge),
                      
                      // Stats
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatColumn(_user.postsCount.toString(), 'posts'),
                          _buildStatColumn(_user.followersCount.toString(), 'followers'),
                          _buildStatColumn(_user.followingCount.toString(), 'following'),
                        ],
                      ),
                      
                      const SizedBox(height: AppConstants.paddingMedium),
                    ],
                  ),
                ),
                
                // Tabs
                TabBar(
                  controller: _tabController,
                  labelColor: Theme.of(context).primaryColor,
                  unselectedLabelColor: AppConstants.greyText,
                  indicatorColor: Theme.of(context).primaryColor,
                  tabs: const [
                    Tab(text: 'Posts'),
                    Tab(text: 'Followers'),
                    Tab(text: 'Following'),
                  ],
                ),
              ],
            ),
          ),
        ];
      },
      body: TabBarView(
        controller: _tabController,
        children: [
          // Posts Tab
          GridView.builder(
            padding: const EdgeInsets.all(2),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
            ),
            itemCount: _user.postsCount > 0 ? _user.postsCount : 4,
            itemBuilder: (context, index) {
              return Container(
                color: Colors.grey[300],
                child: Image.network(
                  'https://via.placeholder.com/150',
                  fit: BoxFit.cover,
                ),
              );
            },
          ),
          
          // Followers Tab
          ListView.builder(
            itemCount: 5,
            itemBuilder: (context, index) {
              return ListTile(
                leading: const CircleAvatar(
                  backgroundImage: NetworkImage('https://via.placeholder.com/150'),
                ),
                title: Text('Follower ${index + 1}'),
                trailing: TextButton(
                  onPressed: () {},
                  child: const Text('Remove'),
                ),
              );
            },
          ),
          
          // Following Tab
          ListView.builder(
            itemCount: 5,
            itemBuilder: (context, index) {
              return ListTile(
                leading: const CircleAvatar(
                  backgroundImage: NetworkImage('https://via.placeholder.com/150'),
                ),
                title: Text('User ${index + 1}'),
                trailing: TextButton(
                  onPressed: () {},
                  child: const Text('Unfollow'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: AppConstants.fontLarge,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: AppConstants.fontMedium,
            color: AppConstants.greyText,
          ),
        ),
      ],
    );
  }
}
