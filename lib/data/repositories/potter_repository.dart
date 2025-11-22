import 'package:pmu_project/data/dtos/characters_dto.dart';
import 'package:pmu_project/data/mappers/characters_mapper.dart';
import 'package:pmu_project/data/repositories/api_interface.dart';
import 'package:pmu_project/domain/models/card_data.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class PotterRepository extends ApiInterface {
  static final Dio _dio = Dio()
    ..interceptors.add(PrettyDioLogger(
    requestHeader: true,
    responseBody: true,
  ));

  static const String _baseUrl = 'https://api.potterdb.com';

  @override
  Future<List<CardData>?> loadData({String? q}) async {
    try {
      const String url = '$_baseUrl/v1/characters';

      final Map<String, dynamic> queryParameters = {};
      if (q != null && q.isNotEmpty) {
        queryParameters['filter[name_cont]'] = q;
      }

      final Response<dynamic> response = await _dio.get<Map<dynamic, dynamic>>(
        url,
        queryParameters: queryParameters.isNotEmpty ? queryParameters : null,
      );

      final CharactersDto dto = CharactersDto.fromJson(response.data as Map<String, dynamic>);
      final List<CardData>? data = dto.data?.map((e) => e.toDomain()).toList();
      return data;
    } on DioException catch (e) {
      print('Dio error: $e');
      return null;
    } catch (e) {
      print('Unexpected error: $e');
      return null;
    }
  }
}