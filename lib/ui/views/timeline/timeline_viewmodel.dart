import 'package:demo/app/app.locator.dart';
import 'package:demo/models/post.dart';
import 'package:demo/services/posts_service.dart';
import 'package:stacked/stacked.dart';

class TimelineViewModel extends ReactiveViewModel {
  final PostsService postsService = locator<PostsService>();

  @override
  List<ListenableServiceMixin> get listenableServices => [postsService];

  List<Post> get posts => postsService.posts;

  void addPost() {
    postsService.addPost(
        Post(title: 'Post 4', content: 'Content 4', author: 'Author 4'));
  }
}
