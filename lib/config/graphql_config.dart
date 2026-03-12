import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'constants.dart';

class GraphQLConfig {
  static HttpLink httpLink = HttpLink(AppConstants.graphqlBaseUrl);

  static ValueNotifier<GraphQLClient>? _client;

  static ValueNotifier<GraphQLClient> get client {
    _client ??= ValueNotifier(
      GraphQLClient(
        link: httpLink,
        cache: GraphQLCache(store: HiveStore()),
      ),
    );
    return _client!;
  }

  static GraphQLClient clientToQuery() {
    return GraphQLClient(
      cache: GraphQLCache(store: HiveStore()),
      link: httpLink,
    );
  }
}
