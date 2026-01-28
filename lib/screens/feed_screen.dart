import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:instagram_clone/models/post.dart';
import 'package:instagram_clone/utils/colors.dart';
import 'package:instagram_clone/models/story.dart';
import 'package:instagram_clone/widgets/post_card.dart';
import 'package:instagram_clone/widgets/story_circle.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Story> dummyStories = [
      const Story(
        username: 'your_story',
        imageUrl:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
      ),
      const Story(
        username: 'travel_junkie',
        imageUrl:
            'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
      ),
      const Story(
        username: 'foodie_life',
        imageUrl:
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
      ),
      const Story(
        username: 'gym_rat',
        imageUrl:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
      ),
      const Story(
        username: 'tech_guru',
        imageUrl:
            'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
      ),
      const Story(
        username: 'nature_lover',
        imageUrl:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
      ),
      const Story(
        username: 'art_corner',
        imageUrl:
            'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
      ),
    ];

    final List<Post> dummyPosts = [
      const Post(
        username: 'johndoe',
        description: 'Exploring the new city! #adventure',
        profileImage:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxzZWFyY2h8Mnx8cGVyc29ufGVufDB8fDB8fA%3D%3D&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
        likes: 123,
        datePublished: '5 minutes ago',
      ),
      const Post(
        username: 'jane_smith',
        description: 'Coffee time ☕',
        profileImage:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxzZWFyY2h8NHx8cGVyc29ufGVufDB8fDB8fA%3D%3D&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxzZWFyY2h8Mnx8Y29mZmVlfGVufDB8fDB8fA%3D%3D&auto=format&fit=crop&w=800&q=60',
        likes: 54,
        datePublished: '2 hours ago',
      ),
      const Post(
        username: 'photographer_daily',
        description: 'Sunset vibes.',
        profileImage:
            'https://images.unsplash.com/photo-1528892952291-009c663ce843?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxzZWFyY2h8MzJ8fHBlcnNvbnxlbnwwfHwwfHw%3D&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1616036740257-9449ea1f6605?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxzZWFyY2h8Mnx8c3Vuc2V0fGVufDB8fDB8fA%3D%3D&auto=format&fit=crop&w=800&q=60',
        likes: 892,
        datePublished: '1 day ago',
      ),
      const Post(
        username: 'travel_blogger',
        description: 'Where to next? ✈️ #wanderlust',
        profileImage:
            'https://images.unsplash.com/photo-1521119989659-a83eee488058?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
        likes: 4321,
        datePublished: '2 days ago',
      ),
      const Post(
        username: 'arch_daily',
        description: 'Modern lines. 🏢',
        profileImage:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1486325212027-8081e485255e?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
        likes: 567,
        datePublished: '3 days ago',
      ),
      const Post(
        username: 'pizza_lover',
        description: 'Best slice in town! 🍕',
        profileImage:
            'https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1513104890138-7c749659a591?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
        likes: 89,
        datePublished: '3 days ago',
      ),
      const Post(
        username: 'puppy_fan',
        description: 'Look at this good boy! 🐶',
        profileImage:
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1543466835-00a7907e9de1?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
        likes: 1240,
        datePublished: '4 days ago',
      ),
      const Post(
        username: 'setup_wars',
        description: 'Minimalist setup goals. 💻',
        profileImage:
            'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1498050108023-c5249f4df085?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
        likes: 3320,
        datePublished: '5 days ago',
      ),
      const Post(
        username: 'fitness_junkie',
        description: 'Leg day was brutal. 💪',
        profileImage:
            'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
        likes: 450,
        datePublished: '5 days ago',
      ),
      const Post(
        username: 'abstract_art',
        description: 'Colors of key. 🎨',
        profileImage:
            'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1541963463532-d68292c34b19?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
        likes: 210,
        datePublished: '6 days ago',
      ),
      const Post(
        username: 'live_concerts',
        description: 'The energy last night! 🎸',
        profileImage:
            'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1459749411177-287ce374e49af?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
        likes: 8765,
        datePublished: '1 week ago',
      ),
      const Post(
        username: 'fashion_icon',
        description: 'OOTD 👗',
        profileImage:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1483985988355-763728e1935b?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
        likes: 1999,
        datePublished: '1 week ago',
      ),
      const Post(
        username: 'forest_hike',
        description: 'Peaceful morning. 🌲',
        profileImage:
            'https://images.unsplash.com/photo-1504593811423-6dd665756598?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
        postImageUrl:
            'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
        likes: 345,
        datePublished: '2 weeks ago',
      ),
    ];

    return Scaffold(
      backgroundColor: mobileBackgroundColor,
      appBar: AppBar(
        backgroundColor: mobileBackgroundColor,
        centerTitle: false,
        title: Text(
          'Instagram',
          style: GoogleFonts.grandHotel(color: primaryColor, fontSize: 32),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.favorite_border_outlined,
              color: primaryColor,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.messenger_outline, color: primaryColor),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // STORIES SECTION
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dummyStories.length,
                itemBuilder: (context, index) {
                  return StoryCircle(
                    username: dummyStories[index].username,
                    imageUrl: dummyStories[index].imageUrl,
                  );
                },
              ),
            ),
            const Divider(color: secondaryColor, thickness: 0.2),
            // POSTS SECTION
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: dummyPosts.length,
              itemBuilder: (context, index) {
                return PostCard(snap: dummyPosts[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
