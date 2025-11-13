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

  return Response.json(
    statusCode: 200,
    body: <String, dynamic>{
      'type': 'https://httpstatuses.io/200',
      'title': 'Success',
      'status': 200,
      'data': <Map<String, dynamic>>[
        <String, dynamic>{
          'id': 1,
          'brand': 'BMW',
          'model': 'M5 Competition',
          'year': 2023,
          'color': 'Black Sapphire',
          'engine': <String, dynamic>{
            'type': 'V8 Twin-Turbo',
            'horsepower': 625,
            'fuel': 'Petrol',
          },
          'price': 145000,
          'features': <String>['Sport Mode', 'Heated Seats', 'Panoramic Roof'],
        },
        <String, dynamic>{
          'id': 2,
          'brand': 'Mercedes-Benz',
          'model': 'AMG GT 63 S',
          'year': 2024,
          'color': 'Graphite Grey',
          'engine': <String, dynamic>{
            'type': 'V8 Biturbo',
            'horsepower': 639,
            'fuel': 'Petrol',
          },
          'price': 189000,
          'features': <String>[
            'Launch Control',
            'Adaptive Suspension',
            'Burmester Sound System'
          ],
        },
        <String, dynamic>{
          'id': 3,
          'brand': 'Audi',
          'model': 'RS7 Sportback',
          'year': 2023,
          'color': 'Nardo Grey',
          'engine': <String, dynamic>{
            'type': 'V8 Twin-Turbo',
            'horsepower': 630,
            'fuel': 'Petrol',
          },
          'price': 158000,
          'features': <String>[
            'Matrix LED Lights',
            'Quattro AWD',
            'Soft Close Doors'
          ],
        },
        <String, dynamic>{
          'id': 4,
          'brand': 'Porsche',
          'model': '911 Turbo S',
          'year': 2024,
          'color': 'Guards Red',
          'engine': <String, dynamic>{
            'type': 'Flat-6 Twin-Turbo',
            'horsepower': 640,
            'fuel': 'Petrol',
          },
          'price': 230000,
          'features': <String>['Rear-Axle Steering', 'Sport Chrono', 'Carbon Brakes'],
        },
        <String, dynamic>{
          'id': 5,
          'brand': 'Ferrari',
          'model': 'F8 Tributo',
          'year': 2022,
          'color': 'Rosso Corsa',
          'engine': <String, dynamic>{
            'type': 'V8 Twin-Turbo',
            'horsepower': 710,
            'fuel': 'Petrol',
          },
          'price': 280000,
          'features': <String>['Manettino Dial', 'Carbon Fiber Trim', 'Launch Control'],
        },
        <String, dynamic>{
          'id': 6,
          'brand': 'Tesla',
          'model': 'Model S Plaid',
          'year': 2024,
          'color': 'Pearl White',
          'engine': <String, dynamic>{
            'type': 'Tri-Motor Electric',
            'horsepower': 1020,
            'fuel': 'Electric',
          },
          'price': 109990,
          'features': <String>['Autopilot', 'Yoke Steering', 'HEPA Filter'],
        },
        <String, dynamic>{
          'id': 7,
          'brand': 'Toyota',
          'model': 'GR Supra',
          'year': 2023,
          'color': 'Nitro Yellow',
          'engine': <String, dynamic>{
            'type': 'Inline-6 Turbo',
            'horsepower': 382,
            'fuel': 'Petrol',
          },
          'price': 56000,
          'features': <String>['Sport Differential', 'Adaptive Suspension', 'Brembo Brakes'],
        },
        <String, dynamic>{
          'id': 8,
          'brand': 'BMW',
          'model': 'i4 M50',
          'year': 2024,
          'color': 'Frozen Portimao Blue',
          'engine': <String, dynamic>{
            'type': 'Dual-Motor Electric',
            'horsepower': 536,
            'fuel': 'Electric',
          },
          'price': 73400,
          'features': <String>['Harman Kardon', 'Adaptive M Suspension', 'HUD'],
        },
        <String, dynamic>{
          'id': 9,
          'brand': 'Lamborghini',
          'model': 'Huracán EVO',
          'year': 2022,
          'color': 'Verde Mantis',
          'engine': <String, dynamic>{
            'type': 'V10 NA',
            'horsepower': 631,
            'fuel': 'Petrol',
          },
          'price': 261000,
          'features': <String>['LDVI System', 'ANIMA Drive Modes', 'Carbon Ceramic Brakes'],
        },
        <String, dynamic>{
          'id': 10,
          'brand': 'Mercedes-Benz',
          'model': 'EQE AMG 53',
          'year': 2024,
          'color': 'High-Tech Silver',
          'engine': <String, dynamic>{
            'type': 'Dual-Motor Electric',
            'horsepower': 617,
            'fuel': 'Electric',
          },
          'price': 112000,
          'features': <String>['Hyperscreen', 'Rear-Axle Steering', 'Air Suspension'],
        },
      ],
      'messages': <String>[],
    },
  );
}


