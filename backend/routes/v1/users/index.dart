import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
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

  final List<Map<String, dynamic>> users = <Map<String, dynamic>>[
    <String, dynamic>{
      'id': 1,
      'name': 'Karam Afandi',
      'username': 'karamafandi',
    },
    <String, dynamic>{
      'id': 2,
      'name': 'Ayşe Yılmaz',
      'username': 'ayse_yilmaz',
    },
    <String, dynamic>{
      'id': 3,
      'name': 'Giorgi Beridze',
      'username': 'giorgi_b',
    },
    <String, dynamic>{
      'id': 4,
      'name': 'Anna Müller',
      'username': 'anna_m',
    },
    <String, dynamic>{
      'id': 5,
      'name': 'Kenji Tanaka',
      'username': 'kenji_t',  
    },
  ];

  return Response.json(
    statusCode: 200,
    body: <String, dynamic>{
      'type': 'https://httpstatuses.io/200',
      'title': 'Success',
      'status': 200,
      'data': users,
      'messages': <String>[],
    },
  );
}