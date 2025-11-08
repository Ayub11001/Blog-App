import 'package:blogger_app/core/theme/app_pallete.dart';
import 'package:blogger_app/core/utils/calc_reading_time.dart';
import 'package:blogger_app/core/utils/format_date.dart';
import 'package:blogger_app/features/blog/domain/entities/blog.dart';
import 'package:flutter/material.dart';

class BlogViewerPage extends StatelessWidget {
  final Blog blog;
  const BlogViewerPage({super.key, required this.blog});
  static route(Blog blog) =>
      MaterialPageRoute(builder: (context) => BlogViewerPage(blog: blog));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Scrollbar(
        
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  blog.title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        
                const SizedBox(height: 24),
        
                Text(
                  'By ${blog.posterName}',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
        
                const SizedBox(height: 4),
        
                Text(
                  '${formatDateBydMMMYYYY(blog.updatedAt)} . ${calculateReadingTime(blog.content)} min',
                  style: const TextStyle(
                    color: AppPallete.greyColor,
                    fontSize: 16,
                  ),
                ),
        
                const SizedBox(height: 20),
        
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(16),
                  child: Image.network(blog.imageUrl),
                ),
        
                const SizedBox(height: 20),
        
                Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 0, 0, 0),
                  child: Text(
                    blog.content,
                    style: TextStyle(fontSize: 16, height: 1.85),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
