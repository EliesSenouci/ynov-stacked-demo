import 'package:demo/models/post.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'timeline_viewmodel.dart';

class TimelineView extends StackedView<TimelineViewModel> {
  const TimelineView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    TimelineViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          viewModel.addPost();
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: viewModel.posts.length,
        itemBuilder: (context, index) {
          return PostCard(post: viewModel.posts[index]);
        },
      ),
    );
  }

  @override
  TimelineViewModel viewModelBuilder(BuildContext context) =>
      TimelineViewModel();
}

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.post,
  });

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(post.title ?? 'Titre'),
            Text(post.content ?? 'Contenu'),
            Text(post.author ?? 'Auteur'),
          ],
        ),
      ),
    );
  }
}
