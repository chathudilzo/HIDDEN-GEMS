import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hidden_gems/02_3d_configurator/controllers/configurator_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:o3d/o3d.dart';

class ConfiguratorScreen extends ConsumerWidget {
  const ConfiguratorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(configuratorProvider);

    final controller = ref.read(configuratorProvider.notifier);

    return Scaffold(
        backgroundColor: const Color(0xFF121212),
        appBar: AppBar(
          title: const Text('Lamborghini Configurator',
              style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            O3D.asset(
                controller: controller.o3dController,
                autoPlay: false,
                autoRotate: false,
                cameraControls: true,
                environmentImage: 'neutral',
                exposure: 1.2,
                src:
                    'assets/models/lamborghini_centenario_lp-770_interior_sdc.glb'),
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: _buildCinematicControls(state, controller),
            ),
          ],
        ));
  }

  Widget _buildCinematicControls(
      ConfiguratorState state, ConfiguratorController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [Colors.black.withOpacity(0.9), Colors.transparent],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'VEHICLE CONTROLS',
            style: TextStyle(
              color: Colors.white70,
              letterSpacing: 2.0,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildControlButton(
                  icon: state.isDoorsOpen
                      ? Icons.sensor_door
                      : Icons.door_front_door,
                  label: state.isDoorsOpen ? 'Close Doors' : 'Open Doors',
                  onTap: controller.toggleDoors,
                  isPrimary: true,
                ),
                const SizedBox(width: 12),
                _buildControlButton(
                  icon: Icons.tire_repair,
                  label: 'Wheels',
                  onTap: controller.focusAlloyWheels,
                ),
                const SizedBox(width: 12),
                _buildControlButton(
                  icon: Icons.air,
                  label: 'Aero',
                  onTap: controller.focusAerodynamics,
                ),
                const SizedBox(width: 12),
                _buildControlButton(
                  icon: Icons.restart_alt,
                  label: 'Reset',
                  onTap: controller.resetCamera,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isPrimary = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isPrimary
              ? Colors.blueAccent.withOpacity(0.2)
              : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isPrimary ? Colors.blueAccent : Colors.white24,
          ),
        ),
        child: Row(
          children: [
            Icon(icon,
                color: isPrimary ? Colors.blueAccent : Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isPrimary ? Colors.blueAccent : Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
