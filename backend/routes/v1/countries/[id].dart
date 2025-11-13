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

  final Map<String, Map<String, dynamic>> byId = <String, Map<String, dynamic>>{
    '1': <String, dynamic>{
      'name': 'Azerbaijan',
      'capital': 'Baku',
      'region': 'Caucasus',
      'population': 10300000,
      'currency': <String, dynamic>{'name': 'Azerbaijani Manat', 'symbol': '₼', 'code': 'AZN'},
      'language': <String, dynamic>{'name': 'Azerbaijani', 'isoCode': 'az'},
      'flagUrl': 'https://flagcdn.com/w320/az.png',
    },
    '2': <String, dynamic>{
      'name': 'Türkiye',
      'capital': 'Ankara',
      'region': 'Anatolia',
      'population': 85340000,
      'currency': <String, dynamic>{'name': 'Turkish Lira', 'symbol': '₺', 'code': 'TRY'},
      'language': <String, dynamic>{'name': 'Turkish', 'isoCode': 'tr'},
      'flagUrl': 'https://flagcdn.com/w320/tr.png',
    },
    '3': <String, dynamic>{
      'name': 'Georgia',
      'capital': 'Tbilisi',
      'region': 'Caucasus',
      'population': 3720000,
      'currency': <String, dynamic>{'name': 'Georgian Lari', 'symbol': '₾', 'code': 'GEL'},
      'language': <String, dynamic>{'name': 'Georgian', 'isoCode': 'ka'},
      'flagUrl': 'https://flagcdn.com/w320/ge.png',
    },
    '4': <String, dynamic>{
      'name': 'Germany',
      'capital': 'Berlin',
      'region': 'Europe',
      'population': 83240000,
      'currency': <String, dynamic>{'name': 'Euro', 'symbol': '€', 'code': 'EUR'},
      'language': <String, dynamic>{'name': 'German', 'isoCode': 'de'},
      'flagUrl': 'https://flagcdn.com/w320/de.png',
    },
    '5': <String, dynamic>{
      'name': 'Japan',
      'capital': 'Tokyo',
      'region': 'Asia',
      'population': 125700000,
      'currency': <String, dynamic>{'name': 'Japanese Yen', 'symbol': '¥', 'code': 'JPY'},
      'language': <String, dynamic>{'name': 'Japanese', 'isoCode': 'ja'},
      'flagUrl': 'https://flagcdn.com/w320/jp.png',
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
      'messages': <String>['Country not found.'],
    },
  );
}


