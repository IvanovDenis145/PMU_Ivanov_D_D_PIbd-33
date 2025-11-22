import 'package:pmu_project/data/repositories/api_interface.dart';
import 'package:pmu_project/domain/models/card_data.dart';

class MockRepository extends ApiInterface {
  @override
  Future<List<CardData>?> loadData() async {
    return [
      CardData(
        'Minecraft',
        description: 'Песочница с открытым миром',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=470172e8eea69364a4fc567a985a2b8df73a8ffe-5233683-images-thumbs&n=13',
      ),
      CardData(
        'Among Us',
        description: 'Мультиплеерная игра на социальную дедукцию',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=f3f8b8275ba33f45e710c2ed05d23e7b5d305b44-16452570-images-thumbs&n=13',
      ),
      CardData(
        'PUBG Mobile',
        description: 'Королевская битва на мобильных устройствах',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=42c6de8dc68cb18be588d993b375649308c1b589-16349001-images-thumbs&n=13',
      ),
      CardData(
        'Clash of Clans',
        description: 'Стратегия в реальном времени',
        imageUrl: 'https://staticg.sportskeeda.com/editor/2025/10/7d84a-17597396000757-1920.jpg',
      ),
      CardData(
        'Candy Crush',
        description: 'Красочная головоломка',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=ec43a88a3fc2ddf984a03b1fc65f3b39a44894f0-16447530-images-thumbs&n=13',
      ),
    ];
  }
}
