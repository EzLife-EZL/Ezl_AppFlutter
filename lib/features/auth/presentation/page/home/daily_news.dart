import 'package:EZL_APP/features/auth/presentation/bloc/article/remote/remote_article_bloc.dart';
import 'package:EZL_APP/features/auth/presentation/bloc/article/remote/remote_article_state.dart';
import 'package:EZL_APP/features/auth/presentation/widgets/article_tile.dart';
import 'package:EZL_APP/features/auth/services/entities/article.dart';
import 'package:EZL_APP/config/routes/app_routes.dart';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class DailyNews extends StatelessWidget {
  const DailyNews({Key ? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }
  _buildAppBar(){
    return AppBar(
      title: Text(
        "Daily News",
        style: TextStyle(
          color: Colors.black87, 
          fontWeight: FontWeight.bold
        )
      ),
    );
  }

  _buildBody(){
    return BlocBuilder<RemoteArticleBloc, RemoteArticleState>(
      builder: (_,state) {
        if (state is RemoteArticleLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is RemoteArticleError) {
          return Center(child: Icon(Icons.refresh) );
        }
        if (state is RemoteArticleDone) {
          return ListView.builder(
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () => _onArticlePressed(context, state.articles![index]),
                child: ArticleWidget(
                  article: state.articles![index]
                ),
              );
            },
            itemCount: state.articles!.length,
          );
        }
        return const SizedBox();
      },
    );
  }

  void _onArticlePressed(BuildContext context, ArticleEntity article) {
    Navigator.pushNamed(
      context, 
      AppRoutes.articleDetails, 
      arguments: article
    );
  }
}