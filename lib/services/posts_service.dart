import 'package:demo/models/post.dart';
import 'package:stacked/stacked.dart';

class PostsService with ListenableServiceMixin {
  PostsService() {
    listenToReactiveValues([posts]);
  }

  List<Post> posts = [
    Post(title: 'Post 1', content: 'Content 1', author: 'Author 1'),
    Post(content: 'Content 2', author: 'Author 2'),
    Post(title: 'Post 3', content: 'Content 3', author: 'Author 3'),
  ];


  Future<List<Post>> getPosts() async {
    await Future.delayed(const Duration(seconds: 2));
    return posts;
  }

  Future<void> addPost(Post post) async {
    posts.add(post);
  }
}
