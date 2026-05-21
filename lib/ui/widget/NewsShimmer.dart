import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class NewsShimmer extends StatelessWidget
{
  const NewsShimmer({super.key});

  @override
  Widget build(BuildContext context)
  {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) => Shimmer.fromColors(
        baseColor: Colors.grey[300]!, highlightColor: Colors.grey[100]!,
        child: Container(margin: EdgeInsets.all(16), height: 100, decoration: BoxDecoration(color: Colors.white,
        borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}