import '../entities/person_entity.dart';
import '../../data/repositories/person_repository_impl.dart';

class GetPeopleUsecase {
  final PersonRepositoryImpl repository;

  GetPeopleUsecase(this.repository);

  Future<List<PersonEntity>> call() async {
    return await repository.getAll();
  }
}
