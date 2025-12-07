import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:chat/Presentation/widgets/CatMessage.dart';

class AudioPlayerWidget extends StatefulWidget {
  final String path;
  final bool isSent;

  const AudioPlayerWidget({
    super.key,
    required this.path,
    required this.isSent,
  });

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerState();
}

class _AudioPlayerState extends State<AudioPlayerWidget> {
  final player = AudioPlayer();
  bool isRunning = false;
  bool isPaused = false;
  double sliderValue = 0.0;
  Duration audioDuration = Duration.zero;

  @override
  void initState() {
    super.initState();

    player.onDurationChanged.listen((data) {
      setState(() {
        audioDuration = data;
      });
    });

    player.onPositionChanged.listen((pos) {
      if (audioDuration.inMilliseconds > 0) {
        setState(() {
          sliderValue = pos.inMilliseconds / audioDuration.inMilliseconds;
        });
      }
    });

    player.onPlayerComplete.listen((event) {
      setState(() {
        isRunning = false;
        sliderValue = 0.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        CustomPaint(
          painter: ChatMessagePainter(
            isBottomRightNotClipped: widget.isSent,
            color: widget.isSent
                ? const Color(0xff55A99D)
                : const Color.fromARGB(255, 187, 172, 172),
          ),
          size: const Size(180, 60),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: SizedBox(
            width: 160,
            height: 50,
            child: Row(
              children: [
                IconButton(
                  onPressed: isRunning ? _pauseAudio : _playAudio,
                  icon: Icon(
                    isRunning ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                  ),
                ),
                Expanded(
                  child: Slider(
                    value: sliderValue.clamp(0.0, 1.0),
                    activeColor: Colors.white,
                    inactiveColor: Colors.white54,
                    onChanged: (t) async {
                      if (isRunning) await _pauseAudio();
                      setState(() {
                        sliderValue = t;
                      });
                    },
                    onChangeEnd: (value) async {
                      await _playerSeek(value);
                      if (isPaused) await _resumeAudio();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _playAudio() async {
    if (!isPaused) {
      await player.play(DeviceFileSource(widget.path));
    } else {
      await _resumeAudio();
    }
    setState(() {
      isRunning = true;
      isPaused = false;
    });
  }

  Future<void> _resumeAudio() async {
    await player.resume();
    setState(() {
      isRunning = true;
      isPaused = false;
    });
  }

  Future<void> _pauseAudio() async {
    await player.pause();
    setState(() {
      isRunning = false;
      isPaused = true;
    });
  }

  Future<void> _playerSeek(double t) async {
    if (audioDuration.inMilliseconds == 0) return;

    final newPos = Duration(
      milliseconds: (t * audioDuration.inMilliseconds).toInt(),
    );
    await player.seek(newPos);

    setState(() {
      sliderValue = t;
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }
}
