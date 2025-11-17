class PostModel {
  final String id;
  final String userId;
  final String username;
  final String userProfileImage;
  final String imageUrl;
  final String caption;
  final int likes;
  final int comments;
  final DateTime timestamp;
  bool isLiked;
  bool isSaved;

  PostModel({
    required this.id,
    required this.userId,
    required this.username,
    required this.userProfileImage,
    required this.imageUrl,
    required this.caption,
    required this.likes,
    required this.comments,
    required this.timestamp,
    this.isLiked = false,
    this.isSaved = false,
  });

  // Mock Data
  static List<PostModel> mockPosts = [
    PostModel(
      id: '1',
      userId: '2',
      username: 'bhaggabilla',
      userProfileImage: 'https://via.placeholder.com/150',
      imageUrl: 'https://via.placeholder.com/400',
      caption: 'My adorable cats enjoying the evening! 🐱✨',
      likes: 234,
      comments: 45,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    PostModel(
      id: '2',
      userId: '3',
      username: 'catbuddy',
      userProfileImage: 'https://via.placeholder.com/150',
      imageUrl: 'https://via.placeholder.com/400',
      caption: 'Beautiful sunset photoshoot with this cutie 📸',
      likes: 567,
      comments: 89,
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    PostModel(
      id: '3',
      userId: '4',
      username: 'pawsome_pets',
      userProfileImage: 'https://via.placeholder.com/150',
      imageUrl: 'https://via.placeholder.com/400',
      caption: 'Playing time! Who else loves playful pets? 🐾',
      likes: 432,
      comments: 67,
      timestamp: DateTime.now().subtract(const Duration(hours: 8)),
    ),
  ];

  // Mock Stories
  static List<Map<String, dynamic>> mockStories = [
    {
      'username': 'bhaggabilla',
      'profileImage': 'https://via.placeholder.com/150',
      'hasStory': true,
    },
    {
      'username': 'catbuddy',
      'profileImage': 'https://via.placeholder.com/150',
      'hasStory': true,
    },
    {
      'username': 'pawsome_pets',
      'profileImage': 'https://via.placeholder.com/150',
      'hasStory': true,
    },
    {
      'username': 'fluffy_tales',
      'profileImage': 'https://via.placeholder.com/150',
      'hasStory': true,
    },
  ];
}
