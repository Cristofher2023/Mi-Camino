import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../providers/app_state.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  bool _remindersEnabled = true;
  bool _tempAlertsEnabled = true;
  bool _darkModeSimulated = false;

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Profile Details Header Card
          Container(
            decoration: BoxDecoration(
              gradient: AppTheme.heroGradient,
              borderRadius: BorderRadius.circular(24),
              boxShadow: AppTheme.mediumShadow,
            ),
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.4),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          appState.patientName[0].toUpperCase(),
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            appState.patientName,
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Diagnóstico: Linfoma Hodgkin',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'Quimioterapia — Ciclo ${appState.currentCycle}',
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Configuration Title
          const Padding(
            padding: EdgeInsets.only(left: 4.0, bottom: 8.0),
            child: Text(
              'Configuración',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppTheme.textSecondary,
                letterSpacing: 0.5,
              ),
            ),
          ),

          // Configuration Options Card
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  value: _remindersEnabled,
                  onChanged: (val) {
                    setState(() {
                      _remindersEnabled = val;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(_remindersEnabled ? 'Recordatorios activados.' : 'Recordatorios desactivados.'),
                        backgroundColor: AppTheme.primary,
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                  secondary: const Icon(Icons.notifications_active_outlined, color: AppTheme.primary),
                  title: const Text('Recordatorios de medicamentos', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  subtitle: const Text('Notificaciones para cada toma programada'),
                  activeColor: AppTheme.primary,
                ),
                const Divider(height: 1, color: AppTheme.border, indent: 56),
                SwitchListTile(
                  value: _tempAlertsEnabled,
                  onChanged: (val) {
                    setState(() {
                      _tempAlertsEnabled = val;
                    });
                  },
                  secondary: const Icon(Icons.warning_amber_rounded, color: Colors.orange),
                  title: const Text('Alertas de temperatura', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  subtitle: const Text('Avisar en caso de registros de fiebre'),
                  activeColor: AppTheme.primary,
                ),
                const Divider(height: 1, color: AppTheme.border, indent: 56),
                SwitchListTile(
                  value: _darkModeSimulated,
                  onChanged: (val) {
                    setState(() {
                      _darkModeSimulated = val;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Tema oscuro (Simulación visual).'),
                        backgroundColor: AppTheme.primary,
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  secondary: const Icon(Icons.dark_mode_outlined, color: Colors.indigo),
                  title: const Text('Modo oscuro', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  subtitle: const Text('Cambiar la interfaz a tonos oscuros'),
                  activeColor: AppTheme.primary,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Tools Title
          const Padding(
            padding: EdgeInsets.only(left: 4.0, bottom: 8.0),
            child: Text(
              'Herramientas Médicas',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppTheme.textSecondary,
                letterSpacing: 0.5,
              ),
            ),
          ),

          // Tools Card
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.picture_as_pdf_outlined, color: AppTheme.accent),
                  title: const Text('Exportar reporte médico', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  subtitle: const Text('Descargar resumen de síntomas y laboratorios'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _exportReport(context, appState),
                ),
                const Divider(height: 1, color: AppTheme.border, indent: 56),
                ListTile(
                  leading: const Icon(Icons.contact_phone_outlined, color: AppTheme.secondary),
                  title: const Text('Contactos de emergencia', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  subtitle: const Text('Llamar a tu oncólogo o centro médico'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showContactsDialog(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Educational Resources Title
          const Padding(
            padding: EdgeInsets.only(left: 4.0, bottom: 8.0),
            child: Text(
              'Recursos de Ayuda',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppTheme.textSecondary,
                letterSpacing: 0.5,
              ),
            ),
          ),

          // Educational Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '¿Cómo manejar los síntomas?',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.textPrimary),
                  ),
                  const SizedBox(height: 8),
                  _buildBulletPoint('Fiebre:', 'Si tu temperatura supera los 37.8°C, ponte en contacto de inmediato con tu equipo médico.'),
                  _buildBulletPoint('Náuseas:', 'Evita alimentos grasosos y toma el Ondansetrón según la frecuencia indicada.'),
                  _buildBulletPoint('Fatiga:', 'Realiza descansos breves durante el día y mantén una hidratación constante de 2 litros al día.'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),

          // Version Footer
          const Center(
            child: Text(
              'Mi Camino • Versión 1.0.0-alpha',
              style: TextStyle(color: AppTheme.textSecondary, fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary)),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary, height: 1.4),
                children: [
                  TextSpan(text: '$title ', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _exportReport(BuildContext context, AppState appState) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: const [
              Icon(Icons.picture_as_pdf_rounded, color: AppTheme.accent, size: 28),
              SizedBox(width: 8),
              Text('Reporte Médico', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Se ha generado un archivo PDF simulado con los datos de tu tratamiento:',
                  style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 16),
                _buildReportField('Paciente:', appState.patientName),
                _buildReportField('Ciclo actual:', 'Ciclo ${appState.currentCycle} (Día ${appState.currentDayOfCycle})'),
                _buildReportField('Medicamentos:', '${appState.medications.length} registrados'),
                _buildReportField('Temperaturas registradas:', '${appState.temperatures.length} registros'),
                if (appState.hemograms.isNotEmpty)
                  _buildReportField('Último hemograma:', 'Hb: ${appState.hemograms.last.hemoglobina} g/dL, Plq: ${(appState.hemograms.last.plaquetas/1000).toInt()}k/µL, Neu: ${appState.hemograms.last.neutrofilos}k/µL'),
                const SizedBox(height: 12),
                const Text(
                  'El reporte está listo para ser enviado por correo o WhatsApp a tu médico tratante.',
                  style: TextStyle(fontSize: 12, color: AppTheme.textSecondary, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar', style: TextStyle(color: AppTheme.textSecondary)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Simulación: Reporte exportado a /Descargas/Mi_Camino_Reporte.pdf'),
                    backgroundColor: AppTheme.success,
                  ),
                );
              },
              child: const Text('Exportar PDF'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildReportField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(width: 6),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary))),
        ],
      ),
    );
  }

  void _showContactsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Contactos de Emergencia', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.person, color: AppTheme.primary),
                title: const Text('Dr. Pérez (Oncólogo)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: const Text('+56 9 1234 5678'),
                trailing: IconButton(
                  icon: const Icon(Icons.phone, color: AppTheme.success),
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Simulando llamada a Dr. Pérez...')),
                    );
                  },
                ),
              ),
              const Divider(height: 1, color: AppTheme.border),
              ListTile(
                leading: const Icon(Icons.local_hospital, color: AppTheme.accent),
                title: const Text('Hospital de Día (Urgencias)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: const Text('+56 2 2987 6543'),
                trailing: IconButton(
                  icon: const Icon(Icons.phone, color: AppTheme.success),
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Simulando llamada a Hospital de Día...')),
                    );
                  },
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar', style: TextStyle(color: AppTheme.textSecondary, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }
}
