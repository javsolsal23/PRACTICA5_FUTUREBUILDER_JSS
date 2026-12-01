
import 'package:flutter/material.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/config/config.dart';

class InfoPaisGeneral extends StatelessWidget {
  InfoPaisGeneral({super.key, required this.nombrePais});

  final String nombrePais;  

    // Referencia al repositorio, de donde obtendremos la lista de continentes
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);


  @override
  Widget build(BuildContext context) {

    return  FutureBuilder(
            future: _repository.infoPais(nombrePais),
            builder: (context, asyncSnapshot) {
              if (!asyncSnapshot.hasData) {
                      return Center(child: const CircularProgressIndicator());
                    }
    
    return SingleChildScrollView(
        child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.network(
                      asyncSnapshot.data!.imagen ?? '',
                      width: 300,
                      height: 200,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 50.0,
                      right: 50.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          asyncSnapshot.data!.nombre,
                          style: const TextStyle(
                            fontSize: 24,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Capital: ${asyncSnapshot.data!.capital}',
                          style: const TextStyle(fontSize: 16,
                          color: Color.fromARGB(255, 100, 99, 99)),
                        ),
                        const SizedBox(height: 16),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6.0),
                          child: Text(
                            asyncSnapshot.data!.descripcion ?? '',
                            textAlign: TextAlign.justify,
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
            },
        );
  }
}
