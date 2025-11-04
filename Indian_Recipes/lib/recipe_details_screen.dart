import 'package:flutter/material.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'modals/recipe_modal.dart';

// class RecipeDetailScreen extends StatefulWidget {
//   final Recipe recipe;
//
//   const RecipeDetailScreen({required this.recipe});
//
//   @override
//   _RecipeDetailScreenState createState() => _RecipeDetailScreenState();
// }

// class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
//   late YoutubePlayerController _controller;
//   late String _videoUrl;
//   bool _isPlayerReady = false;
//
//   @override
//   void initState() {
//     super.initState();
//     // Use the specific video URL provided
//     _videoUrl = 'https://www.youtube.com/watch?v=M4Jjeu2EzTA';
//     String? videoId = YoutubePlayer.convertUrlToId(_videoUrl);
//     if (videoId == null) {
//       print('Invalid YouTube URL: $_videoUrl');
//       videoId = 'M4Jjeu2EzTA'; // Fallback to the video ID directly
//     }
//     _controller = YoutubePlayerController(
//       initialVideoId: videoId,
//       flags: const YoutubePlayerFlags(
//         autoPlay: false,
//         mute: false,
//       ),
//     )..addListener(() {
//       if (_controller.value.isReady && !_isPlayerReady) {
//         setState(() {
//           _isPlayerReady = true;
//         });
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.recipe.title),
//         backgroundColor: Colors.orange,
//       ),
//       body: ListView(
//         children: [
//           // Youtube Player with error handling
//           _isPlayerReady
//               ? YoutubePlayer(
//             controller: _controller,
//             showVideoProgressIndicator: true,
//             progressIndicatorColor: Colors.amber,
//             onReady: () {
//               print('Player is ready');
//             },
//             onEnded: (error) {
//               print('Player error: $error');
//             },
//           )
//               : const Center(child: CircularProgressIndicator()),
//           // List of Video Items
//           ..._getVideoItems(widget.recipe.title),
//         ],
//       ),
//     );
//   }
//
//   List<Widget> _getVideoItems(String recipeTitle) {
//     final videoList = [
//       {
//         'title': '$recipeTitle Recipe - How to make $recipeTitle - Easy ...',
//         'url': 'https://www.youtube.com/watch?v=M4Jjeu2EzTA',
//         'channel': 'kabitaskitchen',
//       },
//       {
//         'title': 'Masala $recipeTitle banane ka sare raja ise video me dekhe aaja...',
//         'url': 'https://www.youtube.com/watch?v=M4Jjeu2EzTA',
//         'channel': 'indianfoodchannel',
//       },
//       {
//         'title': 'Vina $recipeTitle kiyo, bajar jesi anek parato wali aaj...',
//         'url': 'https://www.youtube.com/watch?v=M4Jjeu2EzTA',
//         'channel': 'desifoodie',
//       },
//       {
//         'title': '$recipeTitle Recipe video - Aloo $recipeTitle Recipe ...',
//         'url': 'https://www.youtube.com/watch?v=M4Jjeu2EzTA',
//         'channel': 'homecooking',
//       },
//     ];
//
//     return videoList.map((video) {
//       final videoId = YoutubePlayer.convertUrlToId(video['url']!) ?? 'M4Jjeu2EzTA'; // Use the provided video ID as fallback
//       return Card(
//         margin: const EdgeInsets.all(8.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Stack(
//               children: [
//                 Image.network(
//                   'https://img.youtube.com/vi/$videoId/hqdefault.jpg',
//                   height: 200,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) {
//                     print('Thumbnail error for video ID $videoId: $error');
//                     return Container(
//                       color: Colors.grey,
//                       height: 200,
//                       child: const Center(child: Text('Thumbnail Not Available')),
//                     );
//                   },
//                   loadingBuilder: (context, child, loadingProgress) {
//                     if (loadingProgress == null) return child;
//                     return Container(
//                       height: 200,
//                       color: Colors.grey,
//                       child: const Center(child: CircularProgressIndicator()),
//                     );
//                   },
//                 ),
//                 Center(
//                   child: IconButton(
//                     icon: const Icon(Icons.play_circle_fill, size: 50, color: Colors.red),
//                     onPressed: () {
//                       String? newVideoId = YoutubePlayer.convertUrlToId(video['url']!);
//                       if (newVideoId != null) {
//                         _controller.load(newVideoId);
//                         _controller.play();
//                       } else {
//                         print('Invalid video URL: ${video['url']}');
//                         _controller.load('M4Jjeu2EzTA'); // Fallback to the provided video
//                         _controller.play();
//                       }
//                     },
//                   ),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Text(
//                 video['title']!,
//                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       CircleAvatar(
//                         radius: 15,
//                         backgroundImage: NetworkImage(
//                           'https://via.placeholder.com/30', // Placeholder for channel image
//                         ),
//                         // onError: (error, stackTrace) {
//                         //   return const Icon(Icons.error); // Fallback for image load error
//                         // },
//                       ),
//                       const SizedBox(width: 8),
//                       Text(video['channel']!, style: const TextStyle(fontSize: 12)),
//                     ],
//                   ),
//                   Row(
//                     children: const [
//                       Icon(Icons.favorite_border, color: Colors.grey),
//                       Icon(Icons.content_copy, color: Colors.green),
//                       Icon(Icons.ac_unit_outlined, color: Colors.green),
//                       Icon(Icons.share, color: Colors.grey),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       );
//     }).toList();
//   }
// }