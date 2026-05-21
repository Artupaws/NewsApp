import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/data/models/ArticleModel.dart';
import 'package:news_app/data/repositories/NewsRepository.dart';

abstract class NewsState {}
class NewsInitial extends NewsState{}
class NewsLoading extends NewsState{}
class NewsLoaded extends NewsState
{
  final List<ArticleModel> listModelArticle;
  NewsLoaded(this.listModelArticle);
}
class NewsError extends NewsState
{
  final String message;
  NewsError(this.message);
}

class NewsCubit extends Cubit<NewsState>
{
  final NewsRepository _repository;

  NewsCubit(this._repository) : super(NewsInitial());

  Future<void> getTopHeadlines() async
  {
    try
        {
          emit(NewsLoading());
          final listModelArticle = await _repository.fetchTopHeadlines();
          emit(NewsLoaded(listModelArticle));
        }
    catch(e)
    {
      emit(NewsError("Gagal memuat berita"));
    }
  }
}