import 'package:audiobooks/app/model/position_data.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:just_audio/just_audio.dart';

class Controls extends StatelessWidget {
  final AudioPlayer audioPlayer;
  final Stream<PositionData> positionDataStream;

  const Controls({
    super.key,
    required this.audioPlayer,
    required this.positionDataStream,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: positionDataStream,
      builder: (context, snapshot) {
        final positionData = snapshot.data;
        final duration = positionData?.duration ?? Duration.zero;
        final position = positionData?.position ?? Duration.zero;

        return StreamBuilder<PlayerState>(
          stream: audioPlayer.playerStateStream,
          builder: (context, snapshot1) {
            final playerState = snapshot1.data;
            final processingState = playerState?.processingState;
            final playing = playerState?.playing;
            Widget playButton = IconButton(
              icon: const Icon(Icons.play_arrow_rounded),
              iconSize: 30,
              color: Colors.white,
              onPressed: () {
                audioPlayer.seek(Duration.zero);
              },
            );
            if (!(playing ?? false)) {
              playButton = IconButton(
                icon: const Icon(Icons.play_arrow),
                iconSize: 30,
                color: Colors.white,
                onPressed: audioPlayer.play,
              );
            } else if (processingState != ProcessingState.completed) {
              playButton = IconButton(
                icon: const Icon(Icons.pause),
                iconSize: 30,
                color: Colors.white,
                onPressed: audioPlayer.pause,
              );
            }

            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.backwardFast),
                  iconSize: 30,
                  color: Colors.white,
                  onPressed: () {
                    _seekDuration(
                      position: position,
                      duration: duration,
                      seconds: 60,
                      backward: true,
                    );
                  },
                ),
                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.backward),
                  iconSize: 30,
                  color: Colors.white,
                  onPressed: () {
                    _seekDuration(
                      position: position,
                      duration: duration,
                      seconds: 10,
                      backward: true,
                    );
                  },
                ),
                playButton,
                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.forward),
                  iconSize: 30,
                  color: Colors.white,
                  onPressed: () {
                    _seekDuration(
                      position: position,
                      duration: duration,
                      seconds: 10,
                    );
                  },
                ),
                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.forwardFast),
                  iconSize: 30,
                  color: Colors.white,
                  onPressed: () {
                    _seekDuration(
                      position: position,
                      duration: duration,
                      seconds: 60,
                    );
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  _seekDuration({
    required Duration position,
    required Duration duration,
    required int seconds,
    backward = false,
  }) {
    if (duration == Duration.zero || seconds <= 0) {
      return;
    }
    Duration newPosition = position;
    if (backward) {
      newPosition = position - Duration(seconds: seconds);
    } else {
      newPosition = position + Duration(seconds: seconds);
    }
    audioPlayer.seek(newPosition);
    if (newPosition < Duration.zero) {
      audioPlayer.seekToPrevious();
      return;
    }
    if (newPosition > duration) {
      audioPlayer.seekToNext();
      return;
    }
  }
}
