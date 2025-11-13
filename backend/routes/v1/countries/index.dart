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

  final List<Map<String, dynamic>> countries = <Map<String, dynamic>>[
    <String, dynamic>{
      'id': 1,
      'name': 'Azerbaijan',
      'capital': 'Baku',
      'region': 'Caucasus',
      'population': 10300000,
      'currency': <String, dynamic>{'name': 'Azerbaijani Manat', 'symbol': '₼', 'code': 'AZN'},
      'language': <String, dynamic>{'name': 'Azerbaijani', 'isoCode': 'az'},
      'flagUrl': 'https://flagcdn.com/w320/az.png',
    },
    <String, dynamic>{
      'id': 2,
      'name': 'Türkiye',
      'capital': 'Ankara',
      'region': 'Anatolia',
      'population': 85340000,
      'currency': <String, dynamic>{'name': 'Turkish Lira', 'symbol': '₺', 'code': 'TRY'},
      'language': <String, dynamic>{'name': 'Turkish', 'isoCode': 'tr'},
      'flagUrl': 'https://flagcdn.com/w320/tr.png',
    },
    <String, dynamic>{
      'id': 3,
      'name': 'Georgia',
      'capital': 'Tbilisi',
      'region': 'Caucasus',
      'population': 3720000,
      'currency': <String, dynamic>{'name': 'Georgian Lari', 'symbol': '₾', 'code': 'GEL'},
      'language': <String, dynamic>{'name': 'Georgian', 'isoCode': 'ka'},
      'flagUrl': 'https://flagcdn.com/w320/ge.png',
    },
    <String, dynamic>{
      'id': 4,
      'name': 'Germany',
      'capital': 'Berlin',
      'region': 'Europe',
      'population': 83240000,
      'currency': <String, dynamic>{'name': 'Euro', 'symbol': '€', 'code': 'EUR'},
      'language': <String, dynamic>{'name': 'German', 'isoCode': 'de'},
      'flagUrl': 'https://flagcdn.com/w320/de.png',
    },
    <String, dynamic>{
      'id': 5,
      'name': 'Japan',
      'capital': 'Tokyo',
      'region': 'Asia',
      'population': 125700000,
      'currency': <String, dynamic>{'name': 'Japanese Yen', 'symbol': '¥', 'code': 'JPY'},
      'language': <String, dynamic>{'name': 'Japanese', 'isoCode': 'ja'},
      'flagUrl': 'https://flagcdn.com/w320/jp.png',
    },
  ];

  return Response.json(
    statusCode: 200,
    body: <String, dynamic>{
      'type': 'https://httpstatuses.io/200',
      'title': 'Success',
      'status': 200,
      'data': countries,
      'messages': <String>[],
    },
  );
}



