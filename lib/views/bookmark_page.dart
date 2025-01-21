import 'package:flutter/material.dart';

class Bookmark_Page extends StatefulWidget {
  @override
  _bookmarkpagestate createState() => _bookmarkpagestate();
}

class _bookmarkpagestate extends State<Bookmark_Page> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.jumpToPage(index); 
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: false,
        title: const Text(
          'Bookmark',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey.shade200, 
                      hintText: "Search",
                      prefixIcon: Icon(Icons.search, color: Colors.black), 
                      suffixIcon: IconButton(
                      onPressed: () {
                      },
                      icon: Image.asset(
                        'assets/searchbar_icon.png', 
                        height: 24,
                      ),
                    ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12), 
                        borderSide: BorderSide(color: Colors.grey), 
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              children: [
                Center(child: Text('H', style: TextStyle(fontSize: 20))),
                Center(child: Text('E', style: TextStyle(fontSize: 20))),
                Center(child: Text('B', style: TextStyle(fontSize: 20))),
                Center(child: Text('P', style: TextStyle(fontSize: 20))),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: _buildColoredIcon('assets/home.png', 0),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: _buildColoredIcon('assets/explore.png', 1),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: _buildColoredIcon('assets/bookmark.png', 2),
            label: 'Bookmark',
          ),
          BottomNavigationBarItem(
            icon: _buildColoredIcon('assets/profile1.png', 3),
            label: 'Profile',
          ),
        ],
        selectedItemColor: Color(0xFF1877F2), 
        unselectedItemColor: Colors.grey, 
      ),
    );
  }

  Widget _buildColoredIcon(String assetPath, int index) {
    return Image.asset(
      assetPath,
      height: 24,
      color: _selectedIndex == index ? Color(0xFF1877F2) : Colors.grey, 
    );
  }
}
