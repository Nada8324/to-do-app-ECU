import 'package:hive_ce/hive.dart';
import 'package:to_do_app/task_model.dart';

extension HiveRegistrar on HiveInterface {
  void registerAdapters() {
    registerAdapter(TaskModelAdapter());
  }
}
