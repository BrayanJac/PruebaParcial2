import '../../domain/usecases/get_people_usecase.dart';
import '../../domain/entities/person_entity.dart';
import 'base_viewmodel.dart';

class PersonViewmodel extends BaseViewmodel {
  final GetPeopleUsecase getPeopleUsecase;

  List<PersonEntity> people = [];

  PersonViewmodel(this.getPeopleUsecase);

  Future<void> loadPeople() async {
    setLoading(true);
    people = await getPeopleUsecase();
    setLoading(false);
  }

  List<PersonEntity> filterByGender(String gender) {
    if (gender == "All") return people;
    return people.where((p) => p.gender == gender).toList();
  }

}
