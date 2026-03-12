import 'package:graphql_flutter/graphql_flutter.dart';
import '../models/character.dart';
import '../config/graphql_config.dart';

class GraphqlService {
  final GraphQLClient _client = GraphQLConfig.clientToQuery();

  Future<List<Character>> fetchCharacters() async {
    const String query = r'''
      query GetCharacters {
        characters(page: 1) {
          results {
            id
            name
            image
            status
            species
            gender
          }
        }
      }
    ''';

    try {
      final QueryOptions options = QueryOptions(
        document: gql(query),
        fetchPolicy: FetchPolicy.networkOnly,
      );

      final QueryResult result = await _client.query(options);

      if (result.hasException) {
        throw Exception('Error GraphQL: ${result.exception.toString()}');
      }

      final List<dynamic> results = result.data?['characters']['results'] ?? [];
      return results.map((dynamic item) => Character.fromJson(item)).toList();
    } catch (e) {
      throw Exception('Error al cargar personajes: $e');
    }
  }
}
