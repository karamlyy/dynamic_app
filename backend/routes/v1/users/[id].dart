import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context, String id) {
  if (context.request.method != HttpMethod.get) {
    return Response.json(
      statusCode: 405,
      body: <String, dynamic>{
        'type': 'https://httpstatuses.io/405',
        'title': 'Method Not Allowed',
        'status': 405,
        'data': null,
        'messages': <String>['Only GET is allowed.'],
      },
    );
  }

  final Map<String, Map<String, dynamic>> byId =
      <String, Map<String, dynamic>>{
    '1': <String, dynamic>{
      'name': 'Karam Afandi',
      'username': 'karamafandi',
      
    },
    '2': <String, dynamic>{
      'name': 'Ayşe Yılmaz',
      'username': 'ayse_yilmaz',
      
    },
    '3': <String, dynamic>{
      'name': 'Giorgi Beridze',
      'username': 'giorgi_b',
      
    },
    '4': <String, dynamic>{
      'name': 'Anna Müller',
      'username': 'anna_m',
      
    },
    '5': <String, dynamic>{
      'name': 'Kenji Tanaka',
      'username': 'kenji_t',
      
    },
  };

  if (byId.containsKey(id)) {
    return Response.json(
      statusCode: 200,
      body: <String, dynamic>{
        'type': 'https://httpstatuses.io/200',
        'title': 'Success',
        'status': 200,
        'data': byId[id],
        'messages': <String>[],
      },
    );
  }

  return Response.json(
    statusCode: 404,
    body: <String, dynamic>{
      'type': 'https://httpstatuses.io/404',
      'title': 'Not Found',
      'status': 404,
      'data': null,
      'messages': <String>['User not found.'],
    },
  );
}