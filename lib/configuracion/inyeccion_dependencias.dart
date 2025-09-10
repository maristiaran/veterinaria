import 'package:get_it/get_it.dart';
import '../dominio/repositorios/repositorio_mascotas.dart';
import '../infraestructura/repositorios/repositorio_mascotas_mock.dart';
import '../presentacion/cubits/mascotas_cubit.dart';

final GetIt serviceLocator = GetIt.instance;

Future<void> configurarDependencias() async {
  // Repositorios
  serviceLocator.registerLazySingleton<RepositorioMascotas>(
    () => RepositorioMascotasMock(),
  );

  // Cubits
  serviceLocator.registerFactory<MascotasCubit>(
    () => MascotasCubit(
      repositorioMascotas: serviceLocator<RepositorioMascotas>(),
    ),
  );
}
