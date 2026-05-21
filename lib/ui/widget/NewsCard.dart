import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:news_app/data/models/ArticleModel.dart';
import 'package:news_app/ui/screens/DetailScreen.dart';

class NewsCard extends StatelessWidget
{
  final ArticleModel modelArticle;
  NewsCard({required this.modelArticle});

  @override
  Widget build(BuildContext context)
  {
    return Card
    (
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),
      elevation: 2,
      child : InkWell
      (
       onTap: ()
        {
          Navigator.push(context, MaterialPageRoute(builder: (context) => NewsDetailScreen(modelArticle: modelArticle)),
          );
        },

        child: Row
        (
          children:
          [
            ClipRRect
              (
              borderRadius: BorderRadius.only(topLeft: Radius.circular(12), bottomLeft: Radius.circular(12)),
              child: CachedNetworkImage
                (
                imageUrl: modelArticle.urlToImage ?? '',
                width: 120,
                height: 100,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(color: Colors.grey[200]),
                errorWidget: (context, url, error) => Icon(Icons.broken_image),
              ),
            ),
            Expanded
              (
              child: Padding
                (
                padding: EdgeInsets.all(12),
                child: Column
                  (
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:
                  [
                    Text(modelArticle.title ?? "", maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    SizedBox(height: 8),
                    Text(modelArticle.source?.name ?? "Unknown", style: TextStyle(color: Colors.blue, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}