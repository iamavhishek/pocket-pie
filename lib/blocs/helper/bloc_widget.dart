import 'package:expense_manager_final/blocs/helper/bloc_provider.dart';
import 'package:expense_manager_final/blocs/helper/repo_provider.dart';
import 'package:expense_manager_final/services/instance/instance.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart'
    show MultiRepositoryProvider, MultiBlocProvider;

class BlocInjector extends StatefulWidget {
  final Widget child;
  final Instance instance;
  const new({super.key, required this.child, required this.instance});

  @override
  State<BlocInjector> createState() => _BlocInjectorState();
}

class _BlocInjectorState extends State<BlocInjector> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: repoProvider(widget.instance),
      child: MultiBlocProvider(providers: blocProvider(), child: widget.child),
    );
  }
}
