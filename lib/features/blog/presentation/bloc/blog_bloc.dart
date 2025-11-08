import 'dart:io';
import 'package:blogger_app/core/usecase/usecase.dart';
import 'package:blogger_app/features/blog/domain/entities/blog.dart';
import 'package:blogger_app/features/blog/domain/usecases/get_all_blogs.dart';
import 'package:blogger_app/features/blog/domain/usecases/upload_blog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'blog_event.dart';
part 'blog_state.dart';

class BlogBloc extends Bloc<BlogEvent, BlogState> {
  final UploadBlog _uploadBlog;
  final GetAllBlogs _getAllBlogs;

  BlogBloc({required UploadBlog uploadBlog, required GetAllBlogs getAllBlogs})
    : _uploadBlog = uploadBlog,
      _getAllBlogs = getAllBlogs,
      super(BlogInitial()) {
    on<BlogEvent>((event, emit) => emit(BlogLoading()));
    on<BlogUploaded>(_onBlogUpload);
    on<BlogGetAllBlogs>(_onGetAllBlogs);
  }

  void _onGetAllBlogs(BlogGetAllBlogs event, Emitter<BlogState> emit) async {
    final response = await _getAllBlogs(NoParams());

    response.fold(
      (l) => emit(BlogFailure(error: l.message)),
      (r) => emit(BlogsDisplaySuccess(blogs: r)),
    );
  }

  void _onBlogUpload(BlogUploaded event, Emitter<BlogState> emit) async {
    final result = await _uploadBlog(
      UploadBlogParams(
        content: event.content,
        title: event.title,
        posterId: event.posterId,
        topics: event.topics,
        image: event.image,
      ),
    );

    result.fold(
      (l) => emit(BlogFailure(error: l.message)),
      (r) => emit(BlogUploadSuccess()),
    );
  }
}
