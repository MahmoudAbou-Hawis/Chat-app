import 'dart:io';

import 'package:flutter/material.dart';

import 'package:path_provider/path_provider.dart';

import 'package:record/record.dart';

import 'package:waveform_flutter/waveform_flutter.dart';



class ChatSendBar extends StatefulWidget {

  final void Function(String msg) onSendMessageCallback;

  final void Function(String msg) onSendRecordCallback;



  const ChatSendBar({

    super.key,

    required this.onSendMessageCallback,

    required this.onSendRecordCallback,

  });



  @override

  State<StatefulWidget> createState() => _ChatSendBar();

}



class _ChatSendBar extends State<ChatSendBar> {

  final TextEditingController _editingController = TextEditingController();

  final FocusNode _focusNode = FocusNode();

  final recordVoice = AudioRecorder();



  Stream<Amplitude>? _amplitudeStream;

  String? path;



  bool record = true;

  bool isPaused = false;

  bool isMsg = true;

  bool sendAudio = false;



  @override

  void initState() {

    super.initState();



    recordVoice.hasPermission();



    WidgetsBinding.instance.addPostFrameCallback((_) {

      _focusNode.requestFocus();

    });



    _editingController.addListener(() {

      final hasText = _editingController.text.isNotEmpty;

      if (record == hasText) setState(() => record = !hasText);

    });

  }



  @override

  void dispose() {

    recordVoice.dispose();

    _focusNode.dispose();

    _editingController.dispose();

    super.dispose();

  }



  Future<void> _startRecording() async {

    Directory dir = await getTemporaryDirectory();

    final file = File(

      '${dir.path}/record_${DateTime.now().millisecondsSinceEpoch}.wav',

    );

    await file.create();

    print("FileName : ${file.path}");

    path = file.path;



    await recordVoice.start(RecordConfig(
      encoder: AudioEncoder.wav
    ), path: file.path);



    _amplitudeStream ??= recordVoice.onAmplitudeChanged(

      const Duration(milliseconds: 150),

    );



    setState(() {

      isMsg = false;

      isPaused = false;

      record = false;

    });

  }



  Future<void> _cancelRecording({required bool delete}) async {

    await recordVoice.stop();

    if (delete) {

      final file = File(path ?? '');

      if (await file.exists()) {

        file.delete();

      }

    } else {

      setState(() {

        record = true;

        isMsg = true;

        sendAudio = false;

      });

    }

  }



  Future<void> _resumeVoice() async {

    await recordVoice.resume();

    setState(() => isPaused = false);

  }



  Future<void> _pauseRecord() async {

    await recordVoice.pause();

    setState(() => isPaused = true);

  }



  @override

  Widget build(BuildContext context) {

    return Row(

      children: [

        const SizedBox(width: 8),

        Container(

          height: 50,

          width: MediaQuery.of(context).size.width * 0.8,

          decoration: const BoxDecoration(

            color: Color.fromARGB(255, 236, 232, 232),

            borderRadius: BorderRadius.all(Radius.circular(100)),

          ),

          child: Padding(

            padding: const EdgeInsets.symmetric(horizontal: 25),

            child: isMsg

                ? TextField(

                    controller: _editingController,

                    focusNode: _focusNode,

                    decoration: const InputDecoration(

                      focusedBorder: UnderlineInputBorder(

                        borderSide: BorderSide.none,

                      ),

                      disabledBorder: UnderlineInputBorder(

                        borderSide: BorderSide.none,

                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide.none,
                      ),

                      hint: Text(
                        'Send Message',
                        style: TextStyle(
                          color: Color.fromARGB(255, 170, 170, 170),

                        ),

                      ),

                    ),

                  )

                : Row(

                    children: [

                      Expanded(

                        child: AnimatedWaveList(stream: _amplitudeStream!),

                      ),



                      IconButton(

                        onPressed: isPaused

                            ? () async => await _resumeVoice()

                            : () async => await _pauseRecord(),

                        icon: Icon(isPaused ? Icons.play_arrow : Icons.pause),

                      ),

                      IconButton(

                        onPressed: () async {

                          await _cancelRecording(delete: true);

                          setState(() {

                            record = true;

                            isMsg = true;

                            sendAudio = false;

                          });

                        },

                        icon: const Icon(Icons.delete),

                      ),

                    ],

                  ),

          ),

        ),

        const SizedBox(width: 12),

        InkWell(

          borderRadius: const BorderRadius.all(Radius.circular(100)),

          onTap: record

              ? () async => await _startRecording()

              : isMsg

              ? () {

                  widget.onSendMessageCallback(_editingController.text);

                  _editingController.clear();

                }

              : () async {

                  await _cancelRecording(delete: false);

                  widget.onSendRecordCallback(path!);

                },

          child: Container(

            width: 50,

            height: 50,

            decoration: const BoxDecoration(

              color: Color(0xff55A99D),

              borderRadius: BorderRadius.all(Radius.circular(100)),

            ),

            child: Center(

              child: (record && isMsg)

                  ? const Icon(Icons.mic, color: Colors.white)

                  : Image.asset(

                      'assets/send.png',

                      color: const Color(0xffFFFFFF),

                      width: 17,

                      height: 18,

                    ),

            ),

          ),

        ),

      ],

    );

  }

}

