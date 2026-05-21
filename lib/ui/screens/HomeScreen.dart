import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/ui/widget/NewsCard.dart';
import 'package:news_app/ui/widget/NewsShimmer.dart';
import '../../logic/cubits/news_cubit.dart';
import '../../data/di/injection_container.dart';

class HomeScreen extends StatelessWidget
{
  @override
  Widget build(BuildContext context)
  {
    return BlocProvider
    (create: (context) => sl<NewsCubit>()..getTopHeadlines(),
      child: Scaffold
      (
        backgroundColor: Colors.white,
        appBar: AppBar
        (
          title: const Text("Portal Berita", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
        ),
        body: BlocBuilder<NewsCubit, NewsState>
        (builder: (context, state)
          {
            if(state is NewsLoading)
              {
                return const NewsShimmer();
              }
            else if(state is NewsLoaded)
              {
                return RefreshIndicator
                (
                    onRefresh: ()=> context.read<NewsCubit>().getTopHeadlines(),
                    child: ListView.builder
                    (
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: state.listModelArticle.length,
                      itemBuilder: (context, index)
                      {
                        return NewsCard(modelArticle: state.listModelArticle[index]);
                      },
                    )
                );
              }
            else if (state is NewsError)
            {
              return Center
                (
                child: Column
                  (
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:
                  [const Icon(Icons.error_outline, color: Colors.red, size: 60),
                    const SizedBox(height: 16),
                    Text(state.message),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.read<NewsCubit>().getTopHeadlines(),
                      child: const Text("Coba Lagi"),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}