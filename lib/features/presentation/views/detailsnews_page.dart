import 'package:flutter/material.dart';
import 'package:news_app/features/presentation/views/bookmark_page.dart';
import 'package:news_app/features/presentation/views/comment_page.dart';
import 'package:news_app/features/presentation/views/bookmark_page.dart';

class NewsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: Image.asset('assets/details_share.png'),
            onPressed: () {},
          ),
          IconButton(
            icon: Image.asset('assets/three.png'),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/bbcnews.png',
                    width: 50,
                    height: 50,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'BBC News',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                      const Text(
                        '14m ago',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Following',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/dummy_news.png', 
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 16),
              const Text(
                'Europe',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 8),
              const Text(
                "Ukraine's President Zelensky to BBC: Blood money being paid for Russian oil",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 8),
              const Text(
                'Ukrainian President Volodymyr Zelensky has accused European '
                'countries that continue to buy Russian oil of "earning their money '
                'in other people’s blood".',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'In an interview with the BBC, President Zelensky singled out '
                'Germany and Hungary, accusing them of blocking efforts to embargo '
                'energy sales, from which Russia stands to make up to £250bn '
                '(\$326bn) this year.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: Image.asset('assets/like_icon.png'),
                    onPressed: () {
                    },
                  ),
                  Text('24.5k'),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    icon: Image.asset('assets/comment_icon.png'),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Comments_Page(),
                        ),
                      );
                    },
                  ),
                  Text('1k'),
                ],
              ),
              IconButton(
                icon: Image.asset('assets/bookmark_icon.png'),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Bookmark_Page()));
                },
              ),
            ],
          ),
        ),
      ),
    );

              // const SizedBox(height: 20),
              // Row(
              //   children: [
              //     Row(
              //       children: [
              //         const Icon(Icons.favorite, color: Colors.red, size: 24),
                      // const SizedBox(width: 4),
                      // const Text(
                      //   '24.5K',
                      //   style: TextStyle(fontSize: 14, color: Colors.black87),
                      // ),
              //       ],
              //     ),
              //     const SizedBox(width: 24),
              //     Row(
              //       children: [
              //         const Icon(Icons.mode_comment_outlined,
              //             color: Colors.black87, size: 24),
              //         const SizedBox(width: 4),
              //         const Text(
              //           '1K',
              //           style: TextStyle(fontSize: 14, color: Colors.black87),
              //         ),
              //       ],
              //     ),
              //     const Spacer(),
              //     const Icon(Icons.bookmark_border, color: Colors.black87, size: 24),
              //   ],
              // ),

              // const SizedBox(height: 16),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }
}
