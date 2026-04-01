import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'pose_detector_view.dart';
import 'exercise_logic.dart';

class ExerciseScreen extends StatefulWidget {
  final VoidCallback onUnlock;

  const ExerciseScreen({super.key, required this.onUnlock});

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  final ExerciseLogic _logic = ExerciseLogic();
  static const int _requiredReps = 5;

  void _onPoseDetected(List<Pose> poses) {
    if (poses.isEmpty) return;
    
    setState(() {
      _logic.checkSquat(poses.first);
    });

    if (_logic.squatCount >= _requiredReps) {
      widget.onUnlock();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PoseDetectorView(onPoseDetected: _onPoseDetected),
          Positioned(
            top: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Squats: ${_logic.squatCount} / $_requiredReps',
                  style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          const Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Make sure your full body is visible',
                style: TextStyle(color: Colors.white, fontSize: 16, backgroundColor: Colors.black45),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
