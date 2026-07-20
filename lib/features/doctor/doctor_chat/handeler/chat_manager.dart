




// chat_manager.dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dart_pusher_channels/dart_pusher_channels.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rxdart/rxdart.dart';
import 'package:weslley_brito/constants/app_constants.dart';
import 'package:weslley_brito/features/doctor/doctor_chat/model/GetChatModel.dart';
import 'package:weslley_brito/helpers/di.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import 'package:weslley_brito/networks/models/MessageData.dart';

class ChatManager {
  final String consultantId;

  // Chat states
  final List<DoctorChatModel> _messages = [];
  final BehaviorSubject<List<DoctorChatModel>> _messages$ = BehaviorSubject<List<DoctorChatModel>>();
  final BehaviorSubject<bool> _isLoading$ = BehaviorSubject<bool>.seeded(true);
  final BehaviorSubject<String?> _errorMessage$ = BehaviorSubject<String?>();

  // Pusher
  PusherChannelsClient? _pusherClient;
  StreamSubscription? _connectionSubs;
  StreamSubscription<ChannelReadEvent>? _channelEventSubs;

  // Keyboard
  late final KeyboardVisibilityController _keyboardVisibilityController;
  late final StreamSubscription<bool> _keyboardVisibilitySubscription;

  List<DoctorChatModel> get messages => _messages;
  Stream<List<DoctorChatModel>> get messagesStream => _messages$.stream;
  Stream<bool> get isLoadingStream => _isLoading$.stream;
  Stream<String?> get errorMessageStream => _errorMessage$.stream;

  ChatManager({required this.consultantId}) {
    _initializeKeyboardListener();
  }

  // Initialize keyboard listener
  void _initializeKeyboardListener() {
    _keyboardVisibilityController = KeyboardVisibilityController();
    _keyboardVisibilitySubscription = _keyboardVisibilityController.onChange.listen((visible) {
      // Handle keyboard visibility changes if needed
    });
  }

  // Load initial messages
  Future<void> loadInitialMessages() async {
    try {
      _isLoading$.add(true);
      final response = await getDoctorChatMessagesRxObj.getChatMessages(consultantId);

      _messages.clear();
      _messages.addAll(response);
      _messages$.add(List.from(_messages));

      _isLoading$.add(false);
      _errorMessage$.add(null);
    } catch (e) {
      print("Error loading messages: $e");
      _isLoading$.add(false);
      _errorMessage$.add('Failed to load messages');
    }
  }

  // Initialize Pusher for real-time messages
  void initializePusher() {
    const hostOptions = PusherChannelsOptions.fromHost(
      scheme: 'ws',
      host: 'reverb.doutorfacil.app',
      key: 'opk9vgo9zx9pxo1yyh4d',
      shouldSupplyMetadataQueries: true,
      metadata: PusherChannelsOptionsMetadata.byDefault(),
      port: 8081,
    );

    _pusherClient = PusherChannelsClient.websocket(
      options: hostOptions,
      connectionErrorHandler: (exception, trace, refresh) async {
        print('Connection error: $exception');
        await Future.delayed(const Duration(seconds: 2));
        refresh();
      },
    );

    final myPrivateChannel = _pusherClient!.privateChannel(
      "private-consultation.$consultantId",
      authorizationDelegate: EndpointAuthorizableChannelTokenAuthorizationDelegate.forPrivateChannel(
        authorizationEndpoint: Uri.parse("https://app.doutorfacil.app/api/broadcasting/auth"),
        headers: {
          "Authorization": "Bearer ${appData.read(kKeyAccessToken)}",
        },
      ),
    );

    _connectionSubs = _pusherClient!.onConnectionEstablished.listen((_) {
      print('Pusher connected');
      myPrivateChannel.subscribeIfNotUnsubscribed();
    });

    _channelEventSubs = myPrivateChannel.bind('message.sent').listen((event) {
      try {
        if (event.data != null) {
          final messageData = json.decode(event.data);
          final newMessage = DoctorChatModel.fromJson(messageData['message']);

          _messages.insert(0, newMessage);
          _messages$.add(List.from(_messages));
        }
      } catch (e) {
        print("Error processing Pusher message: $e");
      }
    });

    _pusherClient!.connect();
  }

  // Send text message
  Future<bool> sendTextMessage(String messageText) async {
    try {
      final response = await doctorChatRxObj.sendMessage(MessageData(
          consultationId: consultantId,
          receiverId: "",
          message: messageText.trim(),
          patientMemberId: ""
      ));

      return response != null;
    } catch (e) {
      print("Error sending text message: $e");
      return false;
    }
  }

  // Send file message (image, voice, document)
  Future<bool> sendFileMessage(File file) async {
    try {
      final xFile = XFile(file.path);

      final response = await doctorChatRxObj.sendMessage(MessageData(
        consultationId: consultantId,
        receiverId: "",
        file: xFile,
        patientMemberId: "",
      ));

      return response != null;
    } catch (e) {
      print("Error sending file message: $e");
      return false;
    }
  }

  // Add message locally (for optimistic updates)
  void addMessageLocally(DoctorChatModel message) {
    _messages.insert(0, message);
    _messages$.add(List.from(_messages));
  }

  // Clear error
  void clearError() {
    _errorMessage$.add(null);
  }

  // Dispose resources
  void dispose() {
    _messages$.close();
    _isLoading$.close();
    _errorMessage$.close();
    _keyboardVisibilitySubscription.cancel();
    _connectionSubs?.cancel();
    _channelEventSubs?.cancel();
    _pusherClient?.disconnect();
    _messages.clear();
  }
}