import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/news_provider.dart';
import 'home_screen.dart';

class FavoritesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tin tức yêu thích'),
      ),
      body: Consumer<NewsProvider>(
        builder: (context, provider, child) {
          if (provider.favoriteArticles.isEmpty) {
            return Center(
              child: Text(
                'Chưa có bài viết yêu thích nào.',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            itemCount: provider.favoriteArticles.length,
            itemBuilder: (context, index) {
              final article = provider.favoriteArticles[index];
              return ArticleCard(article: article);
            },
          );
        },
      ),
    );
  }
}
