import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'src/data/datasources/person_api_datasource.dart';
import 'src/data/repositories/person_repository_impl.dart';
import 'src/domain/usecases/get_people_usecase.dart';
import 'src/presentation/viewmodels/person_viewmodel.dart';
import 'src/presentation/routes/app_routes.dart';

void main() {
  final datasource = PersonApiDatasource();
  final repository = PersonRepositoryImpl(datasource);
  final getPeople = GetPeopleUsecase(repository);

  runApp(MyApp(getPeople));
}

class MyApp extends StatelessWidget {
  final GetPeopleUsecase getPeopleUsecase;

  const MyApp(this.getPeopleUsecase, {super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PersonViewmodel(getPeopleUsecase)..loadPeople(),
        )
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.home,
        routes: AppRoutes.routes,
      ),
    );
  }
}
