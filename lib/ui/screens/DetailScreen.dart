import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:news_app/data/models/ArticleModel.dart';


class NewsDetailScreen extends StatefulWidget
{
  final ArticleModel modelArticle;
  const NewsDetailScreen({super.key, required this.modelArticle});

  @override
  State<StatefulWidget> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen>
{

  @override
  void initState()
  {
    super.initState();
  }

  @Preview(name: 'DetailScreen')
  @override
  Widget build(BuildContext context)
  {
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              expandedHeight: 250.0,
              pinned: true,
              stretch: true,
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: true,
                title: Text(
                  widget.modelArticle.source?.name ?? "",
                  style: const TextStyle(color: Colors.white, fontSize: 16.0, fontWeight: FontWeight.bold),
                ),
                background: Hero(
                  tag: widget.modelArticle.url ?? "",
                  child: CachedNetworkImage(
                    imageUrl: widget.modelArticle.urlToImage ?? "",
                    fit: BoxFit.cover,
                    color: Colors.black.withOpacity(0.3),
                    colorBlendMode: BlendMode.darken,
                    placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                ),
              ),
            ),
          ];
        },
        // Pakai InAppWebViewWidget langsung di dalam body NestedScrollView
        body: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(), // Scroll utama ditangani oleh NestedScrollView
          child: SizedBox(
            height: screenHeight - kToolbarHeight, // Mengisi sisa layar agar WebView mau merender
            child: InAppWebView(
              initialUrlRequest: URLRequest(
                url: WebUri(widget.modelArticle.url ?? ""),
              ),
              initialSettings: InAppWebViewSettings(
                useHybridComposition: true,
                transparentBackground: true,
                allowsLinkPreview: true,
                verticalScrollBarEnabled: false, // Menyembunyikan double scrollbar bawaan web
              ),
              gestureRecognizers: {
                Factory<VerticalDragGestureRecognizer>(
                      () => VerticalDragGestureRecognizer(),
                ),
              },
            ),
          ),
        ),
      ),
    );
  }
}