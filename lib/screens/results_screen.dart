import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../providers/app_state.dart';
import '../widgets/custom_chart.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  int? _activeSubScreenIndex;

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);

    return ListenableBuilder(
      listenable: appState,
      builder: (context, child) {
        return _activeSubScreenIndex == null
            ? _buildGridMenu(appState)
            : _buildSubScreen(appState, _activeSubScreenIndex!);
      },
    );
  }

  Widget _buildGridMenu(AppState appState) {
    final String tempStatus = appState.temperatures.isNotEmpty
        ? '${appState.temperatures.last.value}°C - ${appState.temperatures.last.status}'
        : 'Sin registros';
    final String lastHemogramDate = appState.hemograms.isNotEmpty
        ? '${appState.hemograms.last.date.day}/${appState.hemograms.last.date.month}'
        : 'Sin registros';
    final int activeMedCount = appState.medications.length;

    final List<Map<String, dynamic>> menuItems = [
      {
        'title': 'Medicamentos',
        'icon': Icons.medication_rounded,
        'color': AppTheme.primary,
        'status': '$activeMedCount activos',
        'index': 0,
      },
      {
        'title': 'Síntomas',
        'icon': Icons.sick_rounded,
        'color': Colors.orange.shade600,
        'status': 'Registrar hoy',
        'index': 1,
      },
      {
        'title': 'Temperatura',
        'icon': Icons.thermostat_rounded,
        'color': Colors.red.shade600,
        'status': tempStatus,
        'index': 2,
      },
      {
        'title': 'Estado de Ánimo',
        'icon': Icons.mood_rounded,
        'color': Colors.purple.shade600,
        'status': 'Racha: ${appState.moodStreakCount} días',
        'index': 3,
      },
      {
        'title': 'Hemogramas',
        'icon': Icons.bloodtype_rounded,
        'color': AppTheme.accent,
        'status': 'Último: $lastHemogramDate',
        'index': 4,
      },
      {
        'title': 'Evolución',
        'icon': Icons.trending_up_rounded,
        'color': AppTheme.secondary,
        'status': 'Ver gráficos',
        'index': 5,
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(24),
              boxShadow: AppTheme.cardShadow,
            ),
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Resultados de Salud',
                  style: GoogleFonts.inter(
                    color: AppTheme.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Consulta tus últimas métricas y el historial de tu tratamiento.',
                  style: GoogleFonts.inter(
                    color: AppTheme.textSecondary,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.96,
            ),
            itemCount: menuItems.length,
            itemBuilder: (context, index) {
              final item = menuItems[index];
              final Color itemColor = item['color'] as Color;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _activeSubScreenIndex = item['index'] as int;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: AppTheme.cardShadow,
                    border: Border.all(
                      color: AppTheme.border.withValues(alpha: 0.85),
                    ),
                  ),
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              itemColor,
                              itemColor.withValues(alpha: 0.7),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: itemColor.withValues(alpha: 0.25),
                              blurRadius: 14,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Icon(
                          item['icon'] as IconData,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        item['title'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        item['status'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: itemColor,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSubScreen(AppState appState, int index) {
    final List<String> titles = [
      'Medicamentos',
      'Síntomas',
      'Temperatura',
      'Estado de Ánimo',
      'Hemogramas',
      'Evolución de Resultados',
    ];

    Widget body;
    switch (index) {
      case 0:
        body = _buildMedicinesView(appState);
        break;
      case 1:
        body = _buildSymptomsView(appState);
        break;
      case 2:
        body = _buildTemperatureView(appState);
        break;
      case 3:
        body = _buildMoodView(appState);
        break;
      case 4:
        body = _buildHemogramsView(appState);
        break;
      case 5:
        body = _buildEvolutionView(appState);
        break;
      default:
        body = Center(
          child: Text(
            'Módulo no encontrado',
            style: GoogleFonts.inter(
              color: AppTheme.textSecondary,
              fontSize: 14,
            ),
          ),
        );
    }

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: AppTheme.cardShadow,
            border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
          ),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    _activeSubScreenIndex = null;
                  });
                },
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryLight,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.arrow_back_rounded,
                    color: AppTheme.primary,
                    size: 22,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  titles[index],
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: body,
          ),
        ),
      ],
    );
  }

  Widget _buildMedicinesView(AppState appState) {
    final medications = appState.medications;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: medications.map((med) {
        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(20),
            boxShadow: AppTheme.cardShadow,
            border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
          ),
          child: ListTile(
            leading: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: AppTheme.primaryLight,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.medication_rounded,
                color: AppTheme.primary,
                size: 24,
              ),
            ),
            title: Text(
              med.name,
              style: GoogleFonts.inter(
                color: AppTheme.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: Text(
              '${med.frequency} • ${med.timeOfDay}',
              style: GoogleFonts.inter(
                color: AppTheme.textSecondary,
                fontSize: 13,
              ),
            ),
            trailing: Icon(
              med.completedToday
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked,
              color: med.completedToday
                  ? AppTheme.success
                  : AppTheme.textSecondary,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSymptomsView(AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Registra tus síntomas diarios y mantén un seguimiento claro para tu equipo médico.',
          style: GoogleFonts.inter(
            color: AppTheme.textSecondary,
            fontSize: 14,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 18),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add_rounded, color: AppTheme.primary),
          label: Text(
            'Registrar síntomas',
            style: GoogleFonts.inter(
              color: AppTheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppTheme.border),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildTemperatureView(AppState appState) {
    final readings = appState.temperatures.reversed.toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Últimos registros de temperatura',
          style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: 16),
        ...readings.map((reading) {
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(20),
              boxShadow: AppTheme.cardShadow,
              border: Border.all(
                color: AppTheme.border.withValues(alpha: 0.75),
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryLight,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.thermostat_rounded,
                    color: AppTheme.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${reading.value}°C',
                        style: GoogleFonts.inter(
                          color: AppTheme.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        reading.status,
                        style: GoogleFonts.inter(
                          color: AppTheme.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${reading.dateTime.day}/${reading.dateTime.month}',
                  style: GoogleFonts.inter(
                    color: AppTheme.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildMoodView(AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Tu estado de ánimo reciente',
          style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(22),
            boxShadow: AppTheme.cardShadow,
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Último registro: ${appState.latestMood}',
                style: GoogleFonts.inter(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Mantén un seguimiento diario para comprender cómo cambia tu estado de ánimo durante el tratamiento.',
                style: GoogleFonts.inter(
                  color: AppTheme.textSecondary,
                  fontSize: 13,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHemogramsView(AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Historial de hemogramas',
          style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: 16),
        Container(
          height: 240,
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: AppTheme.cardShadow,
            border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
          ),
          padding: const EdgeInsets.all(16),
          child: EvolutionChart(records: appState.hemograms),
        ),
      ],
    );
  }

  Widget _buildEvolutionView(AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Evolución de tus resultados recientes',
          style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: AppTheme.cardShadow,
            border: Border.all(color: AppTheme.border.withValues(alpha: 0.85)),
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Últimos 3 resultados',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 18),
              EvolutionChart(records: appState.hemograms),
            ],
          ),
        ),
      ],
    );
  }
}
