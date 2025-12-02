import '../../domain/entities/person_entity.dart';
import '../../data/repositories/base_repository.dart';
import '../datasources/person_api_datasource.dart';
import '../models/person_model.dart';

class PersonRepositoryImpl implements BaseRepository<PersonEntity> {
  final PersonApiDatasource datasource;

  PersonRepositoryImpl(this.datasource);

  @override
  Future<List<PersonEntity>> getAll() async {
    final data = await datasource.getData();
    return data.map((json) => PersonModel.fromJson(json)).toList();
  }
}
