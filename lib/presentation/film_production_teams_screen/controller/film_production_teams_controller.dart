import 'package:get/get.dart';
import '../models/team_card_model.dart';
import '../../../core/app_export.dart';

class FilmProductionTeamsController extends GetxController {
  RxList<TeamCardModel> preProductionTeams = <TeamCardModel>[].obs;
  RxList<TeamCardModel> productionTeams = <TeamCardModel>[].obs;
  RxList<TeamCardModel> postProductionTeams = <TeamCardModel>[].obs;
  RxList<TeamCardModel> distributionTeams = <TeamCardModel>[].obs;
  RxList<TeamCardModel> additionalRoles = <TeamCardModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    initializeTeamData();
  }

  void initializeTeamData() {
    preProductionTeams.value = [
      TeamCardModel(
        id: '1'.obs,
        title: 'продюсерская\nгруппа'.obs,
        category: 'pre-production'.obs,
      ),
      TeamCardModel(
        id: '2'.obs,
        title: 'творческая\nгруппа'.obs,
        category: 'pre-production'.obs,
      ),
      TeamCardModel(
        id: '3'.obs,
        title: 'операторская\nгруппа'.obs,
        category: 'pre-production'.obs,
      ),
      TeamCardModel(
        id: '4'.obs,
        title: 'художественная\nгруппа'.obs,
        category: 'pre-production'.obs,
      ),
    ];

    productionTeams.value = [
      TeamCardModel(
        id: '5'.obs,
        title: 'режиссеркая\nгруппа'.obs,
        category: 'production'.obs,
      ),
      TeamCardModel(
        id: '6'.obs,
        title: 'операторская\nгруппа'.obs,
        category: 'production'.obs,
      ),
      TeamCardModel(
        id: '7'.obs,
        title: 'звуковая\nгруппа'.obs,
        category: 'production'.obs,
      ),
      TeamCardModel(
        id: '8'.obs,
        title: 'осветительская\nгруппа'.obs,
        category: 'production'.obs,
      ),
      TeamCardModel(
        id: '9'.obs,
        title: 'художественаая\nгруппа'.obs,
        category: 'production'.obs,
      ),
      TeamCardModel(
        id: '10'.obs,
        title: 'транспортная\nгруппа'.obs,
        category: 'production'.obs,
      ),
      TeamCardModel(
        id: '11'.obs,
        title: 'обеспечивающая\nгруппа'.obs,
        category: 'production'.obs,
      ),
      TeamCardModel(
        id: '12'.obs,
        title: 'спец.эффекты'.obs,
        category: 'production'.obs,
      ),
      TeamCardModel(
        id: '13'.obs,
        title: 'каскадерская\nгруппа'.obs,
        category: 'production'.obs,
      ),
    ];

    postProductionTeams.value = [
      TeamCardModel(
        id: '14'.obs,
        title: 'монтажная\nгруппа'.obs,
        category: 'post-production'.obs,
      ),
      TeamCardModel(
        id: '15'.obs,
        title: 'звуковая\nгруппа'.obs,
        category: 'post-production'.obs,
      ),
      TeamCardModel(
        id: '16'.obs,
        title: 'визуальные\nэффекты'.obs,
        category: 'post-production'.obs,
      ),
      TeamCardModel(
        id: '17'.obs,
        title: 'техническая\nгруппа'.obs,
        category: 'post-production'.obs,
      ),
      TeamCardModel(
        id: '18'.obs,
        title: 'цветокоррекция'.obs,
        category: 'post-production'.obs,
      ),
    ];

    distributionTeams.value = [
      TeamCardModel(
        id: '19'.obs,
        title: 'маркетинговая\nгруппа'.obs,
        category: 'distribution'.obs,
      ),
      TeamCardModel(
        id: '20'.obs,
        title: 'Административная\nГруппа'.obs,
        category: 'distribution'.obs,
      ),
    ];

    additionalRoles.value = [
      TeamCardModel(
        id: '21'.obs,
        title: 'консультанты'.obs,
        category: 'additional'.obs,
      ),
      TeamCardModel(
        id: '22'.obs,
        title: 'Стажеры и\nПрактиканты'.obs,
        category: 'additional'.obs,
      ),
    ];
  }

  void selectTeam(TeamCardModel team) {
    print('Selected team: ${team.title?.value}');
    // Handle team selection logic here
  }
}
