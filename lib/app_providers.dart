import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo_scholar/features/todo/data/data_source/local_data_source.dart';
import 'package:todo_scholar/features/todo/data/data_source/todo_superbase_datasource.dart';
import 'package:todo_scholar/features/todo/data/repo/todo_repo_impl.dart';
import 'package:todo_scholar/features/todo/presentation/providers/date_picker/date_picker_bloc.dart';
import 'package:todo_scholar/features/todo/presentation/providers/single_todo/single_todo_bloc.dart';
import 'package:todo_scholar/features/todo/presentation/providers/todo/todo_bloc.dart';

class AppProviders extends StatelessWidget {
  final Widget child;
  const AppProviders({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final client = Supabase.instance.client;

    final dataSource = TodoRemoteDataSourceImpl(client);
    final localSource = TodoLocalDataSourceImpl();

    final repository = TodoRepositoryImpl(dataSource, localSource);
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => TodoBloc(repository)..add(LoadTodos())),
        BlocProvider(create: (_) => AddTaskBloc()),
        BlocProvider(create: (_) => SingleTodoBloc(repository)),

      ],
      child: child,
    );
  }
}
