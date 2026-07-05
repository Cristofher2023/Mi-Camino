class HemogramRecord {
  final String id;
  final DateTime date;
  final double leucocitos; // in /µL, e.g. 2150
  final double neutrofilos; // in x10³ /µL, e.g. 0.8
  final double hemoglobina; // in g/dL, e.g. 9.4
  final double plaquetas; // in /µL, e.g. 58000

  HemogramRecord({
    required this.id,
    required this.date,
    required this.leucocitos,
    required this.neutrofilos,
    required this.hemoglobina,
    required this.plaquetas,
  });
}
