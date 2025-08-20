import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'news_repository.dart';

final newsRepoProvider = Provider<NewsRepository>((_) => NewsRepository());
