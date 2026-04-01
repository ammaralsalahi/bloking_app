import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

class ExerciseLogic {
  bool _isDown = false;
  int squatCount = 0;

  void checkSquat(Pose pose) {
    final leftHip = pose.landmarks[PoseLandmarkType.leftHip];
    final leftKnee = pose.landmarks[PoseLandmarkType.leftKnee];
    final rightHip = pose.landmarks[PoseLandmarkType.rightHip];
    final rightKnee = pose.landmarks[PoseLandmarkType.rightKnee];

    if (leftHip == null || leftKnee == null || rightHip == null || rightKnee == null) return;

    // Simple logic: If hip Y is close to knee Y, it's a squat (down position)
    // Note: Y increases downwards in screen coordinates
    
    final hipY = (leftHip.y + rightHip.y) / 2;
    final kneeY = (leftKnee.y + rightKnee.y) / 2;
    
    // Threshold: Hip is below (greater Y) or close to knee level
    // Adjust threshold as needed
    bool isSquatting = hipY > (kneeY - 100); 

    if (isSquatting) {
      _isDown = true;
    } else if (_isDown && !isSquatting) {
      // Was down, now up -> 1 rep
      _isDown = false;
      squatCount++;
    }
  }
}
