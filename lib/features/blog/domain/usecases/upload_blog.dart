import 'dart:io';
import 'package:blogger_app/core/error/failure.dart';
import 'package:blogger_app/core/usecase/usecase.dart';
import 'package:blogger_app/features/blog/domain/entities/blog.dart';
import 'package:blogger_app/features/blog/domain/repositories/blog_repositories.dart';
import 'package:fpdart/fpdart.dart';

class UploadBlog implements UseCase<Blog, UploadBlogParams> {
  final BlogRepository blogRepository;

  UploadBlog({required this.blogRepository});

  @override
  Future<Either<Failure, Blog>> call(UploadBlogParams params) async {
    return await blogRepository.uploadBlog(
      image: params.image,
      title: params.title,
      content: params.content,
      posterId: params.posterId,
      topics: params.topics,
    );
  }
}

class UploadBlogParams {
  final String content;
  final String title;
  final String posterId;
  final List<String> topics;
  final File image;

  UploadBlogParams({
    required this.content,
    required this.title,
    required this.posterId,
    required this.topics,
    required this.image,
  });
}
