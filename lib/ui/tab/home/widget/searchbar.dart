import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

// Models for the search data
class User {
  final String name;
  final String username;
  final String? avatar;
  final bool isOnline;

  User({
    required this.name,
    required this.username,
    this.avatar,
    this.isOnline = false,
  });
}

class MediaItem {
  final String url;
  final String type;
  final DateTime timestamp;

  MediaItem({
    required this.url,
    required this.type,
    required this.timestamp,
  });
}

// Search Controller using RxDart
class SearchController {
  final BehaviorSubject<String> _searchQuery = BehaviorSubject<String>.seeded('');
  final BehaviorSubject<int> _selectedTab = BehaviorSubject<int>.seeded(0);
  final BehaviorSubject<bool> _showFilters = BehaviorSubject<bool>.seeded(false);
  final BehaviorSubject<List<User>> _suggestedUsers = BehaviorSubject<List<User>>.seeded([]);
  final BehaviorSubject<List<MediaItem>> _mediaItems = BehaviorSubject<List<MediaItem>>.seeded([]);

  // Getters for streams
  Stream<String> get searchQuery => _searchQuery.stream;
  Stream<int> get selectedTab => _selectedTab.stream;
  Stream<bool> get showFilters => _showFilters.stream;
  Stream<List<User>> get suggestedUsers => _suggestedUsers.stream;
  Stream<List<MediaItem>> get mediaItems => _mediaItems.stream;

  // Methods to update streams
  void updateSearchQuery(String query) => _searchQuery.add(query);
  void updateSelectedTab(int index) => _selectedTab.add(index);
  void toggleFilters() => _showFilters.add(!_showFilters.value);

  // Initialize with sample data
  void initializeData() {
    _suggestedUsers.add([
      User(name: 'Shadow Monarch', username: 'baibhav0558', isOnline: true),
      User(name: 'Das', username: 'anand_kumar_dubey', isOnline: false),
      User(name: 'Toad Sage', username: 'toadsage45', isOnline: true),
      User(name: 'neon', username: 'neon8052', isOnline: false),
      User(name: 'jack', username: 'jack_718_', isOnline: true),
      User(name: '! Nihal !', username: 'nihal1487m', isOnline: false),
      User(name: '!- Rakib - TheManWhoSOLDtheWorld', username: 'rakib7425', isOnline: true),
      User(name: '100!Divyansh', username: 'riseningneer', isOnline: false),
      User(name: '3d_tate', username: '3d_tate', isOnline: true),
    ]);

    _mediaItems.add([
      MediaItem(url: 'image1.jpg', type: 'image', timestamp: DateTime.now().subtract(Duration(hours: 2))),
      MediaItem(url: 'image2.jpg', type: 'image', timestamp: DateTime.now().subtract(Duration(hours: 5))),
      MediaItem(url: 'image3.jpg', type: 'image', timestamp: DateTime.now().subtract(Duration(days: 1))),
      MediaItem(url: 'video1.mp4', type: 'video', timestamp: DateTime.now().subtract(Duration(days: 2))),
    ]);
  }

  void dispose() {
    _searchQuery.close();
    _selectedTab.close();
    _showFilters.close();
    _suggestedUsers.close();
    _mediaItems.close();
  }
}

class DiscordSearchScreen extends StatelessWidget {
  final SearchController _controller = SearchController();

  DiscordSearchScreen({Key? key}) : super(key: key) {
    _controller.initializeData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2F3136),
      body: Column(
        children: [
          _buildAppBar(context),
          _buildTabBar(),
          Expanded(
            child: StreamBuilder<int>(
              stream: _controller.selectedTab,
              builder: (context, snapshot) {
                final selectedTab = snapshot.data ?? 0;
                return _buildTabContent(selectedTab);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF40444B),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextField(
                  onChanged: _controller.updateSearchQuery,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(color: Color(0xFF72767D)),
                    prefixIcon: Icon(Icons.search, color: Color(0xFF72767D)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            GestureDetector(
              onTap: _controller.toggleFilters,
              child: StreamBuilder<bool>(
                stream: _controller.showFilters,
                builder: (context, snapshot) {
                  return Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: (snapshot.data ?? false) ? const Color(0xFF5865F2) : const Color(0xFF40444B),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.tune,
                      color: Colors.white,
                      size: 20,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    final tabs = ['Recent', 'People', 'Media', 'Pins', 'Links', 'Files'];
    
    return Container(
      height: 50,
      child: StreamBuilder<int>(
        stream: _controller.selectedTab,
        builder: (context, snapshot) {
          final selectedTab = snapshot.data ?? 0;
          
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: tabs.length,
            itemBuilder: (context, index) {
              final isSelected = index == selectedTab;
              
              return GestureDetector(
                onTap: () => _controller.updateSelectedTab(index),
                child: Container(
                  margin: const EdgeInsets.only(right: 24, top: 8, bottom: 8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        tabs[index],
                        style: TextStyle(
                          color: isSelected ? const Color(0xFF5865F2) : const Color(0xFF72767D),
                          fontSize: 16,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                      Container(
                        height: 2,
                        width: 40,
                        color: isSelected ? const Color(0xFF5865F2) : Colors.transparent,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildTabContent(int selectedTab) {
    return Stack(
      children: [
        _buildMainContent(selectedTab),
        StreamBuilder<bool>(
          stream: _controller.showFilters,
          builder: (context, snapshot) {
            if (snapshot.data ?? false) {
              return _buildFilterOverlay();
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }

  Widget _buildMainContent(int selectedTab) {
    switch (selectedTab) {
      case 0: // Recent
        return _buildRecentContent();
      case 1: // People
        return _buildPeopleContent();
      case 2: // Media
        return _buildMediaContent();
      default:
        return _buildEmptyContent();
    }
  }

  Widget _buildRecentContent() {
    return Column(
      children: [
        _buildSuggestedSection(),
        const SizedBox(height: 16),
        _buildMediaPreviewSection(),
      ],
    );
  }

  Widget _buildPeopleContent() {
    return _buildSuggestedSection();
  }

  Widget _buildMediaContent() {
    return _buildMediaPreviewSection();
  }

  Widget _buildEmptyContent() {
    return const Center(
      child: Text(
        'No content available',
        style: TextStyle(color: Color(0xFF72767D), fontSize: 16),
      ),
    );
  }

  Widget _buildSuggestedSection() {
    return StreamBuilder<List<User>>(
      stream: _controller.suggestedUsers,
      builder: (context, snapshot) {
        final users = snapshot.data ?? [];
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Suggested',
                style: TextStyle(
                  color: Color(0xFF72767D),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return _buildUserTile(user);
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildUserTile(User user) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFF5865F2),
                child: Text(
                  user.name.substring(0, 1).toUpperCase(),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              if (user.isOnline)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3BA55D),
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF2F3136), width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  user.username,
                  style: const TextStyle(
                    color: Color(0xFF72767D),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMediaPreviewSection() {
    return StreamBuilder<List<MediaItem>>(
      stream: _controller.mediaItems,
      builder: (context, snapshot) {
        final mediaItems = snapshot.data ?? [];
        
        if (mediaItems.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Photos & Media',
                    style: TextStyle(
                      color: Color(0xFF72767D),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton(
                    onPressed: () => _controller.updateSelectedTab(2),
                    child: const Text(
                      'View all',
                      style: TextStyle(
                        color: Color(0xFF5865F2),
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 120,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                scrollDirection: Axis.horizontal,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: mediaItems.length,
                itemBuilder: (context, index) {
                  final item = mediaItems[index];
                  return _buildMediaThumbnail(item);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMediaThumbnail(MediaItem item) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF40444B),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: const Color(0xFF36393F),
              child: const Icon(
                Icons.image,
                color: Color(0xFF72767D),
                size: 24,
              ),
            ),
          ),
          if (item.type == 'video')
            const Center(
              child: Icon(
                Icons.play_circle_filled,
                color: Colors.white,
                size: 32,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFilterOverlay() {
    return Container(
      color: Colors.black54,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF36393F),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Filter results...',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      GestureDetector(
                        onTap: _controller.toggleFilters,
                        child: const Icon(
                          Icons.close,
                          color: Color(0xFF72767D),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ..._buildFilterOptions(),
                ],
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: _controller.toggleFilters,
                child: Container(color: Colors.transparent),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFilterOptions() {
    final options = [
      {'icon': Icons.person, 'title': 'From a specific person'},
      {'icon': Icons.alternate_email, 'title': 'Mention someone'},
      {'icon': Icons.attachment, 'title': 'Has specific data'},
      {'icon': Icons.chat, 'title': 'In a specific DM'},
      {'icon': Icons.calendar_today, 'title': 'Sent on a date'},
      {'icon': Icons.calendar_today, 'title': 'Before a date'},
      {'icon': Icons.calendar_today, 'title': 'After a date'},
      {'icon': Icons.person_outline, 'title': 'By author type'},
    ];

    return options.map((option) => _buildFilterOption(option)).toList();
  }

  Widget _buildFilterOption(Map<String, dynamic> option) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF40444B),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              option['icon'] as IconData,
              color: const Color(0xFF72767D),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            option['title'] as String,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
