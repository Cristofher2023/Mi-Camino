import 'package:flutter/material.dart';
import '../models/hemogram.dart';
import '../theme/app_theme.dart';
import 'dart:math' as math;

class EvolutionChart extends StatelessWidget {
  final List<HemogramRecord> records;

  const EvolutionChart({super.key, required this.records});

  @override
  Widget build(BuildContext context) {
    if (records.isEmpty) {
      return Container(
        height: 240,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.border),
        ),
        child: const Center(
          child: Text(
            'No hay datos de hemogramas registrados.',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
        boxShadow: AppTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Chart Title & Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Tendencia del Tratamiento',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Valores en x10³ /µL',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Legend Items
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              _buildLegendItem('Neutrófilos', const Color(0xFFEF4444)), // Red
              const SizedBox(width: 12),
              _buildLegendItem('Plaquetas (x10³)', const Color(0xFF8B5CF6)), // Purple
              const SizedBox(width: 12),
              _buildLegendItem('Hemoglobina (g/dL)', const Color(0xFF0EA5E9)), // Sky Blue
            ],
          ),
          const SizedBox(height: 20),
          // Chart Painter
          AspectRatio(
            aspectRatio: 1.7,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return CustomPaint(
                  size: Size(constraints.maxWidth, constraints.maxHeight),
                  painter: _ChartPainter(records: records),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _ChartPainter extends CustomPainter {
  final List<HemogramRecord> records;

  _ChartPainter({required this.records});

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Setup margins & coordinates
    const double leftMargin = 30.0;
    const double rightMargin = 15.0;
    const double topMargin = 10.0;
    const double bottomMargin = 25.0;

    final double chartWidth = size.width - leftMargin - rightMargin;
    final double chartHeight = size.height - topMargin - bottomMargin;

    // We only display up to the last 5 records to avoid crowding
    final displayRecords = records.length > 5 
        ? records.sublist(records.length - 5) 
        : records;

    final int numPoints = displayRecords.length;

    // 2. Paint grid lines & labels (Y-axis 0 to 60)
    final Paint gridPaint = Paint()
      ..color = AppTheme.border
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final TextPainter textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    const int yDivisions = 6;
    for (int i = 0; i <= yDivisions; i++) {
      final double yVal = (60 / yDivisions) * i;
      final double yPos = topMargin + chartHeight - (chartHeight * (yVal / 60));

      // Draw horizontal grid line
      canvas.drawLine(
        Offset(leftMargin, yPos),
        Offset(leftMargin + chartWidth, yPos),
        gridPaint,
      );

      // Draw Y-axis label
      textPainter.text = TextSpan(
        text: yVal.toInt().toString(),
        style: const TextStyle(
          color: AppTheme.textSecondary,
          fontSize: 10,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(leftMargin - textPainter.width - 6, yPos - textPainter.height / 2),
      );
    }

    if (numPoints == 0) return;

    // 3. Compute X positions
    final List<double> xPosList = [];
    for (int i = 0; i < numPoints; i++) {
      double x = leftMargin;
      if (numPoints > 1) {
        x += (chartWidth / (numPoints - 1)) * i;
      } else {
        x += chartWidth / 2; // Center single point
      }
      xPosList.add(x);

      // Draw X-axis label (date)
      final record = displayRecords[i];
      final String dateStr = "${record.date.day}/${record.date.month}";
      textPainter.text = TextSpan(
        text: dateStr,
        style: const TextStyle(
          color: AppTheme.textSecondary,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, size.height - bottomMargin + 6),
      );
    }

    // 4. Helper to map values to Y positions (clamp value to max 60)
    double getYPos(double val) {
      final double clamped = math.max(0.0, math.min(60.0, val));
      return topMargin + chartHeight - (chartHeight * (clamped / 60));
    }

    // 5. Draw lines for each series
    // Series 1: Neutrófilos (Red)
    _drawSeries(
      canvas, 
      xPosList, 
      displayRecords.map((r) => r.neutrofilos).toList(), 
      const Color(0xFFEF4444), 
      getYPos,
      "neut"
    );

    // Series 2: Plaquetas (Purple)
    // Plaquetas are listed like 58,000 /µL. In x10³ /µL, this is 58.0. So divide by 1000.
    _drawSeries(
      canvas, 
      xPosList, 
      displayRecords.map((r) => r.plaquetas / 1000.0).toList(), 
      const Color(0xFF8B5CF6), 
      getYPos,
      "plaq"
    );

    // Series 3: Hemoglobina (Sky Blue)
    // Hemoglobina is in g/dL. Plotted directly (e.g. 9.4, 10.2).
    _drawSeries(
      canvas, 
      xPosList, 
      displayRecords.map((r) => r.hemoglobina).toList(), 
      const Color(0xFF0EA5E9), 
      getYPos,
      "hemo"
    );
  }

  void _drawSeries(
    Canvas canvas,
    List<double> xPosList,
    List<double> values,
    Color color,
    double Function(double) getYPos,
    String seriesType,
  ) {
    final Path path = Path();
    final Paint linePaint = Paint()
      ..color = color
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final Paint dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final Paint dotOutlinePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final TextPainter textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    for (int i = 0; i < values.length; i++) {
      final double x = xPosList[i];
      final double y = getYPos(values[i]);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    // Draw the connecting line
    canvas.drawPath(path, linePaint);

    // Draw the points & labels
    for (int i = 0; i < values.length; i++) {
      final double x = xPosList[i];
      final double y = getYPos(values[i]);

      // Dot center
      canvas.drawCircle(Offset(x, y), 5.0, dotPaint);
      canvas.drawCircle(Offset(x, y), 5.0, dotOutlinePaint);

      // Label formatting depending on series type
      String labelStr = "";
      if (seriesType == "neut") {
        labelStr = values[i].toStringAsFixed(1);
      } else if (seriesType == "plaq") {
        labelStr = "${values[i].toInt()}k";
      } else if (seriesType == "hemo") {
        labelStr = values[i].toStringAsFixed(1);
      }

      textPainter.text = TextSpan(
        text: labelStr,
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.bold,
          backgroundColor: Colors.white.withOpacity(0.85),
        ),
      );
      textPainter.layout();

      // Position the label slightly above or below the dot to avoid overlapping
      double labelOffset = -15.0;
      if (seriesType == "hemo") {
        labelOffset = 8.0; // Offset hemoglobin below
      } else if (seriesType == "neut") {
        labelOffset = -18.0; // Offset neutrophils slightly higher
      }

      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, y + labelOffset),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ChartPainter oldDelegate) {
    return oldDelegate.records != records;
  }
}
