import 'dart:ui';

import 'package:safarispot/models/safaries.dart';

final Color mainColor = Color.fromRGBO(49, 114, 82, 1);

final List<SafariModel> safariItems = [
  SafariModel(
      path:
          'assets/images/elephant.jpg',
      name: 'Tsavo National Park',
      description:
          'Tsavo is one of the largest national parks in Kenya.',
      location: 'Kenya'),
  SafariModel(
      path:
          'assets/images/buffalo.jpg',
      name: 'Maasai Mara',
      description:
           'Famous for wildebeest migration and big cats.',
      location: 'Kenya'),
SafariModel(
      path: 'assets/images/lion.jpg',
      name: 'Amboseli National Park',
      description:
          'Known for elephants and Kilimanjaro views.',
      location: 'Kenya'),
  SafariModel(
      path:
          'assets/images/leopard.jpg',
      name: 'Nairobi National Park',
      description:
          'Wildlife close to the capital city.',
      location: 'Kenya'),
  SafariModel(
      path:
          'assets/images/rhino.jpg',
      name: 'Samburu National Reserve',
      description:
          'Home to rare species and unique culture.',
      location: 'Kenya')
];
