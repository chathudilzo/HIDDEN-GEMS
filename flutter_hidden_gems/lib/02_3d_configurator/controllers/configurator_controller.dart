import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:o3d/o3d.dart';

class ConfiguratorState {
  final bool isDoorsOpen;

  const ConfiguratorState({this.isDoorsOpen = false});

  ConfiguratorState copyWith({bool? isDoorsOpen}) {
    return ConfiguratorState(
      isDoorsOpen: isDoorsOpen ?? this.isDoorsOpen,
    );
  }
}

class ConfiguratorController extends Notifier<ConfiguratorState> {
  final O3DController o3dController = O3DController();

  @override
  ConfiguratorState build() {
    return const ConfiguratorState();
  }

  void toggleDoors() {
    final newState = !state.isDoorsOpen;

    state = state.copyWith(isDoorsOpen: newState);

    if (newState) {
      o3dController.play(repetitions: 1);
    } else {
      o3dController.pause();
    }
  }

  void focusAlloyWheels() {
    o3dController.cameraOrbit(45, 80, 20);
    o3dController.cameraTarget(1.5, -0.5, 2.0);
  }

  void focusAerodynamics() {
    o3dController.cameraOrbit(180, 20, 60);
    o3dController.cameraTarget(0, 1.5, 0);
  }

  void resetCamera() {
    o3dController.cameraOrbit(45, 60, 80);
    o3dController.cameraTarget(0, 0, 0);
  }
}

final configuratorProvider =
    NotifierProvider<ConfiguratorController, ConfiguratorState>(() {
  return ConfiguratorController();
});
