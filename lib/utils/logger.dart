import 'package:logger/logger.dart';

/// Logger centralizado para toda la app
final logger = Logger(
  printer: PrettyPrinter(
    colors: true,
    printEmojis: true,
    methodCount: 2,
    lineLength: 120,
  ),
  filter: ProductionFilter(),
);

/// Filtro de logs para producción
class ProductionFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    // En desarrollo, mostrar todos los logs
    // En producción, solo mostrar warnings y errors
    return event.level.index >= Level.warning.index;
  }
}
