// import 'dart:async';
// import 'dart:io';
// import 'package:flutter_sound/flutter_sound.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:rxdart/rxdart.dart';
// import 'package:device_info_plus/device_info_plus.dart';
//
// class VoiceRecordingHandler {
//   final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
//
//   // Recording states
//   final BehaviorSubject<bool> _isRecording$ = BehaviorSubject<bool>.seeded(false);
//   final BehaviorSubject<Duration> _recordDuration$ = BehaviorSubject<Duration>.seeded(Duration.zero);
//   final BehaviorSubject<String?> _currentRecordPath$ = BehaviorSubject<String?>.seeded(null);
//   final BehaviorSubject<String> _recordingError$ = BehaviorSubject<String>.seeded('');
//
//   Timer? _recordingTimer;
//   Codec _selectedCodec = Codec.mp3; // Force MP3
//   String _fileExtension = '.mp3';
//   bool _isInitialized = false;
//
//   // Getters for streams
//   Stream<bool> get isRecordingStream => _isRecording$.stream;
//   Stream<Duration> get recordDurationStream => _recordDuration$.stream;
//   Stream<String?> get currentRecordPathStream => _currentRecordPath$.stream;
//   Stream<String> get recordingErrorStream => _recordingError$.stream;
//
//   bool get isRecording => _isRecording$.value;
//   String? get currentRecordPath => _currentRecordPath$.value;
//
//   // Check if device is Android 13+
//   Future<bool> get _isAndroid13OrAbove async {
//     if (Platform.isAndroid) {
//       try {
//         final deviceInfo = DeviceInfoPlugin();
//         final androidInfo = await deviceInfo.androidInfo;
//         return androidInfo.version.sdkInt >= 33;
//       } catch (e) {
//         print("Error checking Android version: $e");
//         return false;
//       }
//     }
//     return false;
//   }
//
//   // Initialize recorder
//   Future<bool> initialize() async {
//     try {
//       // Request microphone permission first (required for all versions)
//       final micStatus = await Permission.microphone.request();
//
//       if (!micStatus.isGranted) {
//         _recordingError$.add('Microphone permission denied');
//         Fluttertoast.showToast(msg: "Microphone permission is required for recording");
//         return false;
//       }
//
//       // Check Android version for storage permissions
//       final isAndroid13Plus = await _isAndroid13OrAbove;
//
//       if (!isAndroid13Plus) {
//         // For Android 12 and below, request storage permissions
//         final storageStatus = await Permission.storage.request();
//         if (!storageStatus.isGranted) {
//           _recordingError$.add('Storage permission denied');
//           Fluttertoast.showToast(msg: "Storage permission is required for saving recordings");
//           return false;
//         }
//       }
//       // For Android 13+, we don't need storage permissions for app-specific directory
//
//       // Initialize recorder
//       await _recorder.openRecorder();
//
//       // Check if MP3 is supported, fallback to AAC if not
//       final isMp3Supported = await _recorder.isEncoderSupported(Codec.mp3);
//       if (!isMp3Supported) {
//         print("MP3 not supported, falling back to AAC");
//         _selectedCodec = Codec.aacADTS;
//         _fileExtension = '.aac';
//       } else {
//         _selectedCodec = Codec.mp3;
//         _fileExtension = '.mp3';
//         print("MP3 encoding supported");
//       }
//
//       _isInitialized = true;
//       _recordingError$.add('');
//       print("Voice recorder initialized successfully");
//       return true;
//     } catch (e) {
//       print("Error initializing recorder: $e");
//       _recordingError$.add('Failed to initialize recorder: $e');
//       Fluttertoast.showToast(msg: "Failed to initialize voice recorder");
//       return false;
//     }
//   }
//
//   // Start recording
//   Future<bool> startRecording() async {
//     try {
//       if (_isRecording$.value) {
//         Fluttertoast.showToast(msg: "Recording already in progress");
//         return false;
//       }
//
//       if (!_isInitialized) {
//         final initialized = await initialize();
//         if (!initialized) {
//           return false;
//         }
//       }
//
//       // Create recording file path in temporary directory
//       final dir = await getTemporaryDirectory();
//       final recordPath = '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}$_fileExtension';
//
//       print("Starting recording to: $recordPath");
//
//       // Start recording with selected codec settings
//       await _recorder.startRecorder(
//         toFile: recordPath,
//         codec: _selectedCodec,
//         sampleRate: 44100,
//         numChannels: 1,
//         bitRate: 128000,
//       );
//
//       _currentRecordPath$.add(recordPath);
//       _isRecording$.add(true);
//       _recordDuration$.add(Duration.zero);
//       _recordingError$.add('');
//
//       // Start timer for recording duration
//       _recordingTimer = Timer.periodic(Duration(seconds: 1), (timer) {
//         _recordDuration$.add(Duration(seconds: timer.tick));
//       });
//
//       Fluttertoast.showToast(msg: "Recording started...");
//       return true;
//     } catch (e) {
//       print("Error starting recording: $e");
//       _recordingError$.add('Failed to start recording: $e');
//       Fluttertoast.showToast(msg: "Failed to start recording");
//       _isRecording$.add(false);
//       return false;
//     }
//   }
//
//   // Stop recording
//   Future<String?> stopRecording() async {
//     try {
//       _recordingTimer?.cancel();
//       _recordingTimer = null;
//
//       if (!_isRecording$.value) {
//         return null;
//       }
//
//       print("Stopping recording...");
//       await _recorder.stopRecorder();
//       _isRecording$.add(false);
//
//       final filePath = _currentRecordPath$.value;
//       if (filePath != null) {
//         final file = File(filePath);
//
//         // Add a small delay to ensure file is fully written
//         await Future.delayed(Duration(milliseconds: 200));
//
//         if (await file.exists()) {
//           final length = await file.length();
//           final sizeInKB = length / 1024;
//
//           print("Recording saved successfully:");
//           print("- Path: $filePath");
//           print("- Format: ${_getFormatName()}");
//           print("- Size: ${sizeInKB.toStringAsFixed(2)} KB");
//           print("- Duration: ${_recordDuration$.value}");
//
//           // Validate file
//           if (sizeInKB < 1) {
//             print("ERROR: File too small, deleting...");
//             _deleteRecording(filePath);
//             Fluttertoast.showToast(msg: "Recording too short");
//             return null;
//           }
//
//           Fluttertoast.showToast(msg: "Recording saved (${sizeInKB.toStringAsFixed(1)} KB)");
//           return filePath;
//         } else {
//           print("ERROR: Recorded file not found at path: $filePath");
//           Fluttertoast.showToast(msg: "Error: Recording file not found");
//         }
//       }
//
//       return null;
//     } catch (e) {
//       print("Error stopping recording: $e");
//       _recordingError$.add('Error stopping recording: $e');
//       Fluttertoast.showToast(msg: "Error saving recording");
//       return null;
//     }
//   }
//
//   // Delete recording
//   void deleteRecording(String filePath) {
//     _deleteRecording(filePath);
//   }
//
//   void _deleteRecording(String filePath) {
//     try {
//       final file = File(filePath);
//       if (file.existsSync()) {
//         file.deleteSync();
//         print("Voice recording deleted: $filePath");
//         Fluttertoast.showToast(msg: "Recording deleted");
//       }
//     } catch (e) {
//       print("Error deleting recording: $e");
//       Fluttertoast.showToast(msg: "Error deleting recording");
//     }
//
//     if (_currentRecordPath$.value == filePath) {
//       _currentRecordPath$.add(null);
//     }
//   }
//
//   // Get format name
//   String _getFormatName() {
//     switch (_selectedCodec) {
//       case Codec.mp3: return "MP3";
//       case Codec.aacADTS: return "AAC";
//       case Codec.opusOGG: return "OGG";
//       default: return "AUDIO";
//     }
//   }
//
//   // Get current recording duration
//   Duration get currentDuration => _recordDuration$.value;
//
//   // Get file extension
//   String get fileExtension => _fileExtension;
//
//   // Get codec info
//   String get codecInfo => _getFormatName();
//
//   // Toggle recording
//   Future<void> toggleRecording() async {
//     if (_isRecording$.value) {
//       await stopRecording();
//     } else {
//       await startRecording();
//     }
//   }
//
//   // Cancel current recording
//   Future<void> cancelRecording() async {
//     if (_isRecording$.value) {
//       final path = _currentRecordPath$.value;
//       await stopRecording();
//       if (path != null) {
//         _deleteRecording(path);
//       }
//       Fluttertoast.showToast(msg: "Recording cancelled");
//     }
//   }
//
//   // Check permissions status
//   Future<Map<String, PermissionStatus>> checkPermissions() async {
//     final isAndroid13Plus = await _isAndroid13OrAbove;
//
//     final permissions = <String, PermissionStatus>{};
//
//     // Always check microphone
//     permissions['microphone'] = await Permission.microphone.status;
//
//     // Only check storage for Android 12 and below
//     if (!isAndroid13Plus) {
//       permissions['storage'] = await Permission.storage.status;
//     }
//
//     return permissions;
//   }
//
//   // Request permissions explicitly
//   Future<bool> requestPermissions() async {
//     try {
//       // Request microphone permission
//       final micStatus = await Permission.microphone.request();
//       if (!micStatus.isGranted) {
//         return false;
//       }
//
//       // For Android 12 and below, request storage
//       final isAndroid13Plus = await _isAndroid13OrAbove;
//       if (!isAndroid13Plus) {
//         final storageStatus = await Permission.storage.request();
//         if (!storageStatus.isGranted) {
//           return false;
//         }
//       }
//
//       return true;
//     } catch (e) {
//       print("Error requesting permissions: $e");
//       return false;
//     }
//   }
//
//   // Dispose resources
//   void dispose() {
//     _recordingTimer?.cancel();
//     _recordingTimer = null;
//     _isRecording$.close();
//     _recordDuration$.close();
//     _currentRecordPath$.close();
//     _recordingError$.close();
//     _recorder.closeRecorder();
//     print("VoiceRecordingHandler disposed");
//   }
//
//   // Reset recording state
//   void reset() {
//     _currentRecordPath$.add(null);
//     _recordDuration$.add(Duration.zero);
//     _recordingError$.add('');
//   }
//
//   // Get recording info
//   Map<String, dynamic> getRecordingInfo() {
//     return {
//       'isRecording': _isRecording$.value,
//       'duration': _recordDuration$.value,
//       'filePath': _currentRecordPath$.value,
//       'format': _getFormatName(),
//       'fileExtension': _fileExtension,
//       'isInitialized': _isInitialized,
//     };
//   }
// }
//
//
//
//
//

///>>>>>>>>>>>>>>>>>>>>>> here is the next part for ios >>>>>>>>>>>>>>>>>>>>

//
// import 'dart:async';
// import 'dart:io';
// import 'package:flutter_sound/flutter_sound.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:rxdart/rxdart.dart';
// import 'package:device_info_plus/device_info_plus.dart';
//
// class VoiceRecordingHandler {
//   final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
//
//   // Recording states
//   final BehaviorSubject<bool> _isRecording$ = BehaviorSubject<bool>.seeded(false);
//   final BehaviorSubject<Duration> _recordDuration$ = BehaviorSubject<Duration>.seeded(Duration.zero);
//   final BehaviorSubject<String?> _currentRecordPath$ = BehaviorSubject<String?>.seeded(null);
//   final BehaviorSubject<String> _recordingError$ = BehaviorSubject<String>.seeded('');
//
//   Timer? _recordingTimer;
//   Codec _selectedCodec = Codec.aacADTS; // Default to AAC for better iOS compatibility
//   String _fileExtension = '.m4a';
//   bool _isInitialized = false;
//
//   // Getters for streams
//   Stream<bool> get isRecordingStream => _isRecording$.stream;
//   Stream<Duration> get recordDurationStream => _recordDuration$.stream;
//   Stream<String?> get currentRecordPathStream => _currentRecordPath$.stream;
//   Stream<String> get recordingErrorStream => _recordingError$.stream;
//
//   bool get isRecording => _isRecording$.value;
//   String? get currentRecordPath => _currentRecordPath$.value;
//
//   // Check if device is Android 13+
//   Future<bool> get _isAndroid13OrAbove async {
//     if (Platform.isAndroid) {
//       try {
//         final deviceInfo = DeviceInfoPlugin();
//         final androidInfo = await deviceInfo.androidInfo;
//         return androidInfo.version.sdkInt >= 33;
//       } catch (e) {
//         print("Error checking Android version: $e");
//         return false;
//       }
//     }
//     return false;
//   }
//
//   // iOS-specific permission handling
//   Future<bool> _requestIOSPermissions() async {
//     try {
//       // For iOS, we only need microphone permission
//       final status = await Permission.microphone.request();
//
//       if (status.isGranted) {
//         return true;
//       } else if (status.isDenied) {
//         _recordingError$.add('Microphone permission denied by user');
//         Fluttertoast.showToast(msg: "Please grant microphone permission in Settings");
//       } else if (status.isPermanentlyDenied) {
//         _recordingError$.add('Microphone permission permanently denied');
//         // Guide user to app settings
//         Fluttertoast.showToast(msg: "Please enable microphone permission in Settings");
//         await openAppSettings();
//       }
//       return false;
//     } catch (e) {
//       print("Error requesting iOS permissions: $e");
//       _recordingError$.add('Error requesting microphone permission: $e');
//       return false;
//     }
//   }
//
//   // Android-specific permission handling
//   Future<bool> _requestAndroidPermissions() async {
//     try {
//       // Request microphone permission
//       final micStatus = await Permission.microphone.request();
//       if (!micStatus.isGranted) {
//         _recordingError$.add('Microphone permission denied');
//         Fluttertoast.showToast(msg: "Microphone permission is required for recording");
//         return false;
//       }
//
//       // Check Android version for storage permissions
//       final isAndroid13Plus = await _isAndroid13OrAbove;
//
//       if (!isAndroid13Plus) {
//         // For Android 12 and below, request storage permissions
//         final storageStatus = await Permission.storage.request();
//         if (!storageStatus.isGranted) {
//           _recordingError$.add('Storage permission denied');
//           Fluttertoast.showToast(msg: "Storage permission is required for saving recordings");
//           return false;
//         }
//       }
//       // For Android 13+, we don't need storage permissions for app-specific directory
//
//       return true;
//     } catch (e) {
//       print("Error requesting Android permissions: $e");
//       _recordingError$.add('Failed to request permissions: $e');
//       return false;
//     }
//   }
//
//   // Initialize recorder
//   Future<bool> initialize() async {
//     try {
//       // Request permissions based on platform
//       bool permissionsGranted;
//       if (Platform.isIOS) {
//         permissionsGranted = await _requestIOSPermissions();
//       } else {
//         permissionsGranted = await _requestAndroidPermissions();
//       }
//
//       if (!permissionsGranted) {
//         return false;
//       }
//
//       // Initialize recorder
//       await _recorder.openRecorder();
//
//       // Set codec based on platform for best compatibility
//       if (Platform.isIOS) {
//         // iOS works best with AAC
//         _selectedCodec = Codec.aacADTS;
//         _fileExtension = '.m4a';
//         print("Using AAC codec for iOS");
//       } else {
//         // For Android, try MP3 first, fallback to AAC
//         final isMp3Supported = await _recorder.isEncoderSupported(Codec.mp3);
//         if (isMp3Supported) {
//           _selectedCodec = Codec.mp3;
//           _fileExtension = '.mp3';
//           print("Using MP3 codec for Android");
//         } else {
//           _selectedCodec = Codec.aacADTS;
//           _fileExtension = '.aac';
//           print("MP3 not supported, using AAC for Android");
//         }
//       }
//
//       _isInitialized = true;
//       _recordingError$.add('');
//       print("Voice recorder initialized successfully");
//       return true;
//     } catch (e) {
//       print("Error initializing recorder: $e");
//       _recordingError$.add('Failed to initialize recorder: $e');
//       Fluttertoast.showToast(msg: "Failed to initialize voice recorder");
//       return false;
//     }
//   }
//
//   // Start recording
//   Future<bool> startRecording() async {
//     try {
//       if (_isRecording$.value) {
//         Fluttertoast.showToast(msg: "Recording already in progress");
//         return false;
//       }
//
//       if (!_isInitialized) {
//         final initialized = await initialize();
//         if (!initialized) {
//           return false;
//         }
//       }
//
//       // Double-check permission status before recording (especially for iOS)
//       final micStatus = await Permission.microphone.status;
//       if (!micStatus.isGranted) {
//         _recordingError$.add('Microphone permission not granted');
//         Fluttertoast.showToast(msg: "Microphone permission required");
//
//         // Re-request permission
//         final reInitialized = await initialize();
//         if (!reInitialized) {
//           return false;
//         }
//       }
//
//       // Create recording file path in temporary directory
//       final dir = await getTemporaryDirectory();
//       final recordPath = '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}$_fileExtension';
//
//       print("Starting recording to: $recordPath");
//
//       // Start recording with platform-specific settings
//       if (Platform.isIOS) {
//         // iOS settings
//         await _recorder.startRecorder(
//           toFile: recordPath,
//           codec: _selectedCodec,
//           sampleRate: 44100,
//           numChannels: 1,
//           bitRate: 128000,
//         );
//       } else {
//         // Android settings
//         await _recorder.startRecorder(
//           toFile: recordPath,
//           codec: _selectedCodec,
//           sampleRate: 44100,
//           numChannels: 1,
//           bitRate: 128000,
//         );
//       }
//
//       _currentRecordPath$.add(recordPath);
//       _isRecording$.add(true);
//       _recordDuration$.add(Duration.zero);
//       _recordingError$.add('');
//
//       // Start timer for recording duration
//       _recordingTimer = Timer.periodic(Duration(seconds: 1), (timer) {
//         _recordDuration$.add(Duration(seconds: timer.tick));
//       });
//
//       Fluttertoast.showToast(msg: "Recording started...");
//       return true;
//     } catch (e) {
//       print("Error starting recording: $e");
//       _recordingError$.add('Failed to start recording: $e');
//       Fluttertoast.showToast(msg: "Failed to start recording");
//       _isRecording$.add(false);
//       return false;
//     }
//   }
//
//   // Stop recording
//   Future<String?> stopRecording() async {
//     try {
//       _recordingTimer?.cancel();
//       _recordingTimer = null;
//
//       if (!_isRecording$.value) {
//         return null;
//       }
//
//       print("Stopping recording...");
//       await _recorder.stopRecorder();
//       _isRecording$.add(false);
//
//       final filePath = _currentRecordPath$.value;
//       if (filePath != null) {
//         final file = File(filePath);
//
//         // Add a small delay to ensure file is fully written
//         await Future.delayed(Duration(milliseconds: 500));
//
//         if (await file.exists()) {
//           final length = await file.length();
//           final sizeInKB = length / 1024;
//
//           print("Recording saved successfully:");
//           print("- Path: $filePath");
//           print("- Format: ${_getFormatName()}");
//           print("- Size: ${sizeInKB.toStringAsFixed(2)} KB");
//           print("- Duration: ${_recordDuration$.value}");
//
//           // Validate file
//           if (sizeInKB < 1) {
//             print("ERROR: File too small, deleting...");
//             _deleteRecording(filePath);
//             Fluttertoast.showToast(msg: "Recording too short");
//             return null;
//           }
//
//           Fluttertoast.showToast(msg: "Recording saved (${sizeInKB.toStringAsFixed(1)} KB)");
//           return filePath;
//         } else {
//           print("ERROR: Recorded file not found at path: $filePath");
//           Fluttertoast.showToast(msg: "Error: Recording file not found");
//         }
//       }
//
//       return null;
//     } catch (e) {
//       print("Error stopping recording: $e");
//       _recordingError$.add('Error stopping recording: $e');
//       Fluttertoast.showToast(msg: "Error saving recording");
//       return null;
//     }
//   }
//
//   // Delete recording
//   void deleteRecording(String filePath) {
//     _deleteRecording(filePath);
//   }
//
//   void _deleteRecording(String filePath) {
//     try {
//       final file = File(filePath);
//       if (file.existsSync()) {
//         file.deleteSync();
//         print("Voice recording deleted: $filePath");
//         Fluttertoast.showToast(msg: "Recording deleted");
//       }
//     } catch (e) {
//       print("Error deleting recording: $e");
//       Fluttertoast.showToast(msg: "Error deleting recording");
//     }
//
//     if (_currentRecordPath$.value == filePath) {
//       _currentRecordPath$.add(null);
//     }
//   }
//
//   // Get format name
//   String _getFormatName() {
//     switch (_selectedCodec) {
//       case Codec.mp3: return "MP3";
//       case Codec.aacADTS: return "AAC";
//       case Codec.opusOGG: return "OGG";
//       case Codec.pcm16: return "PCM16";
//       default: return "AUDIO";
//     }
//   }
//
//   // Get current recording duration
//   Duration get currentDuration => _recordDuration$.value;
//
//   // Get file extension
//   String get fileExtension => _fileExtension;
//
//   // Get codec info
//   String get codecInfo => _getFormatName();
//
//   // Toggle recording
//   Future<void> toggleRecording() async {
//     if (_isRecording$.value) {
//       await stopRecording();
//     } else {
//       await startRecording();
//     }
//   }
//
//   // Cancel current recording
//   Future<void> cancelRecording() async {
//     if (_isRecording$.value) {
//       final path = _currentRecordPath$.value;
//       await stopRecording();
//       if (path != null) {
//         _deleteRecording(path);
//       }
//       Fluttertoast.showToast(msg: "Recording cancelled");
//     }
//   }
//
//   // Check permissions status
//   Future<Map<String, PermissionStatus>> checkPermissions() async {
//     final permissions = <String, PermissionStatus>{};
//
//     // Always check microphone
//     permissions['microphone'] = await Permission.microphone.status;
//
//     // Only check storage for Android 12 and below
//     if (Platform.isAndroid) {
//       final isAndroid13Plus = await _isAndroid13OrAbove;
//       if (!isAndroid13Plus) {
//         permissions['storage'] = await Permission.storage.status;
//       }
//     }
//
//     return permissions;
//   }
//
//   // Request permissions explicitly
//   Future<bool> requestPermissions() async {
//     try {
//       if (Platform.isIOS) {
//         return await _requestIOSPermissions();
//       } else {
//         return await _requestAndroidPermissions();
//       }
//     } catch (e) {
//       print("Error requesting permissions: $e");
//       return false;
//     }
//   }
//
//   // Check if we have required permissions
//   Future<bool> get hasRequiredPermissions async {
//     final micStatus = await Permission.microphone.status;
//     if (!micStatus.isGranted) {
//       return false;
//     }
//
//     if (Platform.isAndroid) {
//       final isAndroid13Plus = await _isAndroid13OrAbove;
//       if (!isAndroid13Plus) {
//         final storageStatus = await Permission.storage.status;
//         return storageStatus.isGranted;
//       }
//     }
//
//     return true;
//   }
//
//   // Dispose resources
//   void dispose() {
//     _recordingTimer?.cancel();
//     _recordingTimer = null;
//     _isRecording$.close();
//     _recordDuration$.close();
//     _currentRecordPath$.close();
//     _recordingError$.close();
//     _recorder.closeRecorder();
//     print("VoiceRecordingHandler disposed");
//   }
//
//   // Reset recording state
//   void reset() {
//     _currentRecordPath$.add(null);
//     _recordDuration$.add(Duration.zero);
//     _recordingError$.add('');
//   }
//
//   // Get recording info
//   Map<String, dynamic> getRecordingInfo() {
//     return {
//       'isRecording': _isRecording$.value,
//       'duration': _recordDuration$.value,
//       'filePath': _currentRecordPath$.value,
//       'format': _getFormatName(),
//       'fileExtension': _fileExtension,
//       'isInitialized': _isInitialized,
//     };
//   }
// }






import 'dart:async';
import 'dart:io';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:rxdart/rxdart.dart';
import 'package:device_info_plus/device_info_plus.dart';

class VoiceRecordingHandler {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();

  // Recording states
  final BehaviorSubject<bool> _isRecording$ = BehaviorSubject<bool>.seeded(false);
  final BehaviorSubject<Duration> _recordDuration$ = BehaviorSubject<Duration>.seeded(Duration.zero);
  final BehaviorSubject<String?> _currentRecordPath$ = BehaviorSubject<String?>.seeded(null);
  final BehaviorSubject<String> _recordingError$ = BehaviorSubject<String>.seeded('');

  Timer? _recordingTimer;
  Codec _selectedCodec = Codec.aacADTS; // Default to AAC for better iOS compatibility
  String _fileExtension = '.m4a';
  bool _isInitialized = false;

  // Getters for streams
  Stream<bool> get isRecordingStream => _isRecording$.stream;
  Stream<Duration> get recordDurationStream => _recordDuration$.stream;
  Stream<String?> get currentRecordPathStream => _currentRecordPath$.stream;
  Stream<String> get recordingErrorStream => _recordingError$.stream;

  bool get isRecording => _isRecording$.value;
  String? get currentRecordPath => _currentRecordPath$.value;

  // Check if device is Android 13+
  Future<bool> get _isAndroid13OrAbove async {
    if (Platform.isAndroid) {
      try {
        final deviceInfo = DeviceInfoPlugin();
        final androidInfo = await deviceInfo.androidInfo;
        return androidInfo.version.sdkInt >= 33;
      } catch (e) {
        print("Error checking Android version: $e");
        return false;
      }
    }
    return false;
  }

  // Explicitly request microphone permission
  Future<bool> requestMicrophonePermission() async {
    try {
      print("Requesting microphone permission...");

      final status = await Permission.microphone.request();

      print("Microphone permission status: $status");

      switch (status) {
        case PermissionStatus.granted:
          _recordingError$.add('');
          print("Microphone permission GRANTED");
          return true;
        case PermissionStatus.denied:
          _recordingError$.add('Microphone permission denied');
          Fluttertoast.showToast(
              msg: "Microphone permission is required for recording. Please allow access.",
              toastLength: Toast.LENGTH_LONG
          );
          print("Microphone permission DENIED");
          return false;
        case PermissionStatus.permanentlyDenied:
          _recordingError$.add('Microphone permission permanently denied');
          Fluttertoast.showToast(
              msg: "Microphone permission is blocked. Please enable it in Settings.",
              toastLength: Toast.LENGTH_LONG
          );
          print("Microphone permission PERMANENTLY DENIED - opening settings");
          // Open app settings so user can enable it manually
          await openAppSettings();
          return false;
        case PermissionStatus.restricted:
          _recordingError$.add('Microphone access restricted');
          Fluttertoast.showToast(
              msg: "Microphone access is restricted on this device.",
              toastLength: Toast.LENGTH_LONG
          );
          print("Microphone access RESTRICTED");
          return false;
        case PermissionStatus.limited:
          _recordingError$.add('Microphone access limited');
          print("Microphone access LIMITED");
          return true; // Limited access might still work for recording
        default:
          print("Microphone permission UNKNOWN STATUS: $status");
          return false;
      }
    } catch (e) {
      print("Error requesting microphone permission: $e");
      _recordingError$.add('Error requesting permission: $e');
      return false;
    }
  }

  // Check and request permission before user tries to record
  Future<bool> ensureRecordingPermissions() async {
    try {
      final currentStatus = await Permission.microphone.status;

      print("Current microphone permission status: $currentStatus");

      if (currentStatus.isGranted || currentStatus.isLimited) {
        print("Microphone permission already granted or limited");
        return true;
      }

      if (currentStatus.isDenied) {
        print("Microphone permission denied - requesting again");
        // Request permission explicitly
        return await requestMicrophonePermission();
      }

      if (currentStatus.isPermanentlyDenied || currentStatus.isRestricted) {
        print("Microphone permission permanently denied or restricted");
        // Guide user to settings
        _recordingError$.add('Microphone permission not available. Please enable in Settings.');
        Fluttertoast.showToast(
            msg: "Please enable microphone permission in Settings",
            toastLength: Toast.LENGTH_LONG
        );

        // Open app settings
        final opened = await openAppSettings();
        if (opened) {
          print("Opened app settings, waiting for user...");
          // Wait a bit for user to potentially change settings
          await Future.delayed(Duration(seconds: 2));

          // Check status again
          final newStatus = await Permission.microphone.status;
          print("New microphone permission status after settings: $newStatus");
          return newStatus.isGranted;
        }
        return false;
      }

      return false;
    } catch (e) {
      print("Error ensuring permissions: $e");
      return false;
    }
  }

  // iOS-specific permission handling
  Future<bool> _requestIOSPermissions() async {
    try {
      print("Requesting iOS permissions...");
      return await requestMicrophonePermission();
    } catch (e) {
      print("Error requesting iOS permissions: $e");
      _recordingError$.add('Error requesting iOS permissions: $e');
      return false;
    }
  }

  // Android-specific permission handling
  Future<bool> _requestAndroidPermissions() async {
    try {
      print("Requesting Android permissions...");
      // Request microphone permission
      final micStatus = await Permission.microphone.request();
      if (!micStatus.isGranted) {
        _recordingError$.add('Microphone permission denied');
        Fluttertoast.showToast(msg: "Microphone permission is required for recording");
        return false;
      }

      // Check Android version for storage permissions
      final isAndroid13Plus = await _isAndroid13OrAbove;

      if (!isAndroid13Plus) {
        // For Android 12 and below, request storage permissions
        final storageStatus = await Permission.storage.request();
        if (!storageStatus.isGranted) {
          _recordingError$.add('Storage permission denied');
          Fluttertoast.showToast(msg: "Storage permission is required for saving recordings");
          return false;
        }
      }
      // For Android 13+, we don't need storage permissions for app-specific directory

      return true;
    } catch (e) {
      print("Error requesting Android permissions: $e");
      _recordingError$.add('Failed to request permissions: $e');
      return false;
    }
  }

  // Initialize recorder
  Future<bool> initialize() async {
    try {
      print("Initializing voice recorder...");

      // Request permissions based on platform
      bool permissionsGranted;
      if (Platform.isIOS) {
        permissionsGranted = await _requestIOSPermissions();
      } else {
        permissionsGranted = await _requestAndroidPermissions();
      }

      if (!permissionsGranted) {
        print("Permissions not granted for recording");
        return false;
      }

      // Initialize recorder
      await _recorder.openRecorder();
      print("Recorder opened successfully");

      // Set codec based on platform for best compatibility
      if (Platform.isIOS) {
        // iOS works best with AAC
        _selectedCodec = Codec.aacADTS;
        _fileExtension = '.m4a';
        print("Using AAC codec (.m4a) for iOS");
      } else {
        // For Android, try MP3 first, fallback to AAC
        final isMp3Supported = await _recorder.isEncoderSupported(Codec.mp3);
        if (isMp3Supported) {
          _selectedCodec = Codec.mp3;
          _fileExtension = '.mp3';
          print("Using MP3 codec for Android");
        } else {
          _selectedCodec = Codec.aacADTS;
          _fileExtension = '.aac';
          print("MP3 not supported, using AAC for Android");
        }
      }

      _isInitialized = true;
      _recordingError$.add('');
      print("Voice recorder initialized successfully");
      return true;
    } catch (e) {
      print("Error initializing recorder: $e");
      _recordingError$.add('Failed to initialize recorder: $e');
      Fluttertoast.showToast(msg: "Failed to initialize voice recorder");
      return false;
    }
  }

  // Start recording
  Future<bool> startRecording() async {
    try {
      if (_isRecording$.value) {
        Fluttertoast.showToast(msg: "Recording already in progress");
        return false;
      }

      // First, explicitly ensure we have microphone permission
      print("Ensuring recording permissions...");
      final hasPermission = await ensureRecordingPermissions();
      if (!hasPermission) {
        print("Recording permission not granted");
        return false;
      }

      // Then initialize if needed
      if (!_isInitialized) {
        print("Recorder not initialized, initializing now...");
        final initialized = await initialize();
        if (!initialized) {
          return false;
        }
      }

      // Double-check permission status before recording (especially for iOS)
      final micStatus = await Permission.microphone.status;
      if (!micStatus.isGranted && !micStatus.isLimited) {
        _recordingError$.add('Microphone permission not granted');
        Fluttertoast.showToast(msg: "Microphone permission required");

        // Re-request permission
        final reInitialized = await initialize();
        if (!reInitialized) {
          return false;
        }
      }

      // Create recording file path in temporary directory
      final dir = await getTemporaryDirectory();
      final recordPath = '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}$_fileExtension';

      print("Starting recording to: $recordPath");

      // Start recording with platform-specific settings
      if (Platform.isIOS) {
        // iOS settings
        await _recorder.startRecorder(
          toFile: recordPath,
          codec: _selectedCodec,
          sampleRate: 44100,
          numChannels: 1,
          bitRate: 128000,
        );
      } else {
        // Android settings
        await _recorder.startRecorder(
          toFile: recordPath,
          codec: _selectedCodec,
          sampleRate: 44100,
          numChannels: 1,
          bitRate: 128000,
        );
      }

      _currentRecordPath$.add(recordPath);
      _isRecording$.add(true);
      _recordDuration$.add(Duration.zero);
      _recordingError$.add('');

      // Start timer for recording duration
      _recordingTimer = Timer.periodic(Duration(seconds: 1), (timer) {
        _recordDuration$.add(Duration(seconds: timer.tick));
      });

      print("Recording started successfully");
      Fluttertoast.showToast(msg: "Recording started...");
      return true;
    } catch (e) {
      print("Error starting recording: $e");
      _recordingError$.add('Failed to start recording: $e');
      Fluttertoast.showToast(msg: "Failed to start recording");
      _isRecording$.add(false);
      return false;
    }
  }

  // Stop recording
  Future<String?> stopRecording() async {
    try {
      _recordingTimer?.cancel();
      _recordingTimer = null;

      if (!_isRecording$.value) {
        print("No recording in progress to stop");
        return null;
      }

      print("Stopping recording...");
      await _recorder.stopRecorder();
      _isRecording$.add(false);

      final filePath = _currentRecordPath$.value;
      if (filePath != null) {
        final file = File(filePath);

        // Add a small delay to ensure file is fully written
        await Future.delayed(Duration(milliseconds: 500));

        if (await file.exists()) {
          final length = await file.length();
          final sizeInKB = length / 1024;
          final duration = _recordDuration$.value;

          print("Recording saved successfully:");
          print("- Path: $filePath");
          print("- Format: ${_getFormatName()}");
          print("- Size: ${sizeInKB.toStringAsFixed(2)} KB");
          print("- Duration: $duration");

          // Validate file
          if (sizeInKB < 1) {
            print("ERROR: File too small, deleting...");
            _deleteRecording(filePath);
            Fluttertoast.showToast(msg: "Recording too short");
            return null;
          }

          Fluttertoast.showToast(msg: "Recording saved (${sizeInKB.toStringAsFixed(1)} KB)");
          return filePath;
        } else {
          print("ERROR: Recorded file not found at path: $filePath");
          Fluttertoast.showToast(msg: "Error: Recording file not found");
        }
      }

      return null;
    } catch (e) {
      print("Error stopping recording: $e");
      _recordingError$.add('Error stopping recording: $e');
      Fluttertoast.showToast(msg: "Error saving recording");
      return null;
    }
  }

  // Delete recording
  void deleteRecording(String filePath) {
    _deleteRecording(filePath);
  }

  void _deleteRecording(String filePath) {
    try {
      final file = File(filePath);
      if (file.existsSync()) {
        file.deleteSync();
        print("Voice recording deleted: $filePath");
        Fluttertoast.showToast(msg: "Recording deleted");
      }
    } catch (e) {
      print("Error deleting recording: $e");
      Fluttertoast.showToast(msg: "Error deleting recording");
    }

    if (_currentRecordPath$.value == filePath) {
      _currentRecordPath$.add(null);
    }
  }

  // Get format name
  String _getFormatName() {
    switch (_selectedCodec) {
      case Codec.mp3: return "MP3";
      case Codec.aacADTS: return "AAC";
      case Codec.opusOGG: return "OGG";
      case Codec.pcm16: return "PCM16";
      default: return "AUDIO";
    }
  }

  // Get current recording duration
  Duration get currentDuration => _recordDuration$.value;

  // Get file extension
  String get fileExtension => _fileExtension;

  // Get codec info
  String get codecInfo => _getFormatName();

  // Toggle recording
  Future<void> toggleRecording() async {
    if (_isRecording$.value) {
      await stopRecording();
    } else {
      await startRecording();
    }
  }

  // Cancel current recording
  Future<void> cancelRecording() async {
    if (_isRecording$.value) {
      final path = _currentRecordPath$.value;
      await stopRecording();
      if (path != null) {
        _deleteRecording(path);
      }
      Fluttertoast.showToast(msg: "Recording cancelled");
    }
  }

  // Check permissions status
  Future<Map<String, PermissionStatus>> checkPermissions() async {
    final permissions = <String, PermissionStatus>{};

    // Always check microphone
    final micStatus = await Permission.microphone.status;
    permissions['microphone'] = micStatus;
    print("Current microphone permission: $micStatus");

    // Only check storage for Android 12 and below
    if (Platform.isAndroid) {
      final isAndroid13Plus = await _isAndroid13OrAbove;
      if (!isAndroid13Plus) {
        final storageStatus = await Permission.storage.status;
        permissions['storage'] = storageStatus;
        print("Current storage permission: $storageStatus");
      }
    }

    return permissions;
  }

  // Request permissions explicitly
  Future<bool> requestPermissions() async {
    try {
      if (Platform.isIOS) {
        return await _requestIOSPermissions();
      } else {
        return await _requestAndroidPermissions();
      }
    } catch (e) {
      print("Error requesting permissions: $e");
      return false;
    }
  }

  // Check if we have required permissions
  Future<bool> get hasRequiredPermissions async {
    final micStatus = await Permission.microphone.status;
    print("Required permissions check - Microphone: $micStatus");

    if (!micStatus.isGranted && !micStatus.isLimited) {
      return false;
    }

    if (Platform.isAndroid) {
      final isAndroid13Plus = await _isAndroid13OrAbove;
      if (!isAndroid13Plus) {
        final storageStatus = await Permission.storage.status;
        print("Required permissions check - Storage: $storageStatus");
        return storageStatus.isGranted;
      }
    }

    return true;
  }

  // Debug method to check permission status
  void debugPermissionStatus() async {
    final status = await Permission.microphone.status;
    print("=== DEBUG PERMISSION STATUS ===");
    print("Microphone permission: $status");
    print("Should appear in Settings: ${status.isPermanentlyDenied || status.isGranted || status.isDenied}");
    print("===============================");
  }

  // Dispose resources
  void dispose() {
    _recordingTimer?.cancel();
    _recordingTimer = null;
    _isRecording$.close();
    _recordDuration$.close();
    _currentRecordPath$.close();
    _recordingError$.close();
    _recorder.closeRecorder();
    print("VoiceRecordingHandler disposed");
  }

  // Reset recording state
  void reset() {
    _currentRecordPath$.add(null);
    _recordDuration$.add(Duration.zero);
    _recordingError$.add('');
  }

  // Get recording info
  Map<String, dynamic> getRecordingInfo() {
    return {
      'isRecording': _isRecording$.value,
      'duration': _recordDuration$.value,
      'filePath': _currentRecordPath$.value,
      'format': _getFormatName(),
      'fileExtension': _fileExtension,
      'isInitialized': _isInitialized,
    };
  }
}