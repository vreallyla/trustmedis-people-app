import 'package:graphql/client.dart';
import 'package:trustmedis_careezy/common/constants/config.dart';

class GraphQLSubHelpers {
  late GraphQLClient client;

  GraphQLSubHelpers() {
    // Setup WebSocketLink to connect to the GraphQL server via WebSocket
    final WebSocketLink websocketLink = WebSocketLink(
      Config.wsGql,
      config: const SocketClientConfig(
        autoReconnect:
            true, // Automatically reconnect if the connection is lost
        inactivityTimeout: Duration(seconds: 30), // Timeout for inactivity
      ),
    );

    // Initialize GraphQLClient with the WebSocket link and cache
    client = GraphQLClient(
      link: websocketLink,
      cache: GraphQLCache(), // Using a simple in-memory cache
    );
  }

  // Function to start a subscription with a custom GraphQL document
  Stream<QueryResult> run(String documentSubscribe,
      {Map<String, dynamic>? variables}) {
    final subscriptionOptions = SubscriptionOptions(
      document: gql(documentSubscribe), // The GraphQL document for subscription
      variables: variables ?? {}, // Optional variables for the subscription
    );

    // Return a stream from the subscription
    return client.subscribe(subscriptionOptions);
  }
}
