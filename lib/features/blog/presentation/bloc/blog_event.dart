part of 'blog_bloc.dart';

@immutable
sealed class BlogEvent {}

final class BlogUploaded extends BlogEvent {
  final String content;
  final String title;
  final String posterId;
  final List<String> topics;
  final File image;

  BlogUploaded({
    required this.content,
    required this.title,
    required this.posterId,
    required this.topics,
    required this.image,
  });
}

final class BlogGetAllBlogs extends BlogEvent {}
