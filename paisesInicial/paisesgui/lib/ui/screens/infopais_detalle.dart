

import 'package:flutter/material.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/widgets/my_weather_info.dart';

class InfoPaisDetalle extends StatelessWidget {
  InfoPaisDetalle({super.key, required this.nombrePais});

  final String nombrePais;
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);


  @override
  Widget build(BuildContext context) {
    
    return FutureBuilder(
      future: _repository.infoPais(nombrePais), 
      builder: (context, asyncSnapshot) {
        if (!asyncSnapshot.hasData) {
          return Center(child: CircularProgressIndicator());
        }
      

    // TO-DO
    // Añadir la información siguiente sobre el país:
    // Población (num. de habitantes), latitud y longitud.
    // Podéis combinar Column y Row para mostrar la información tabulada


    // Antes de la información, deberemos mostrar la información sobre el tiempo en el país,
    // mediante el widtget personalizado MyWeatherInfo(), que se os proporciona ya implementado
    return SingleChildScrollView(
        child: Column(
          children: [
            MyWeatherInfo(
              latitud: asyncSnapshot.data!.latitud,
              longitud: asyncSnapshot.data!.longitud,
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Población: '
                      ),
                      Text(
                        '${asyncSnapshot.data!.poblacion}'
                      ),
                    ]
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Latitud: '
                      ),
                      Text(
                        '${asyncSnapshot.data!.latitud}'
                      )
                    ]
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Longitud: '
                      ),
                      Text(
                        '${asyncSnapshot.data!.longitud}'
                      )
                    ]
                  ),
                ],
              ),
            )
        ],
      ),
    );
      }
    );
  }
}
