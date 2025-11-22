import 'package:pmu_project/data/dtos/characters_dto.dart';
import 'package:pmu_project/domain/models/card_data.dart';

const _imagePlaceholder = 'https://avatars.mds.yandex.net/i?id=d7980bf1e42a30943d28fc0d018348eb4a48c5fe-7019444-images-thumbs&n=13';
const String nothing = 'не известно';

extension CharacterDataDtoToModel on CharacterDataDto {
  CardData toDomain() => CardData(
      attributes?.name ?? 'UNKNOWN',
      imageUrl: attributes?.image ?? _imagePlaceholder,
      description: '${attributes?.born ?? nothing} - ${attributes?.died ?? nothing}',
  );
}