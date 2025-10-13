import 'package:EZL_APP/config/theme/app_themes.dart';
import 'package:EZL_APP/features/auth/presentation/bloc/article/remote/remote_article_event.dart';
import 'package:EZL_APP/features/auth/presentation/page/home/daily_news.dart';
import 'package:EZL_APP/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/auth/presentation/bloc/article/remote/remote_article_bloc.dart';
import 'package:EZL_APP/config/routes/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  runApp(const EzlApp());
}

class EzlApp extends StatelessWidget {
  const EzlApp({Key ? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RemoteArticleBloc>(
      create: (context) => sl()..add(const GetArticles()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: theme(),
        home: DailyNews(),
        onGenerateRoute: AppRoutes.onGenerateRoute, 
      ),
      
    );
  }
}
