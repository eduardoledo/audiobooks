import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import 'package:audiobooks/app/controls.dart';
import 'package:audiobooks/app/media_metadata.dart';
import 'package:audiobooks/app/model/position_data.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:rxdart/rxdart.dart';

class PlayerPage extends StatefulWidget {
  const PlayerPage({super.key});

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  late AudioPlayer _audioPlayer;

  final _playlist = [
    AudioSource.asset(
      'assets/first.mp3',
      tag: MediaItem(
        id: '1',
        title: 'First',
        artUri: Uri.parse('https://picsum.photos/201'),
      ),
    ),
    AudioSource.uri(
      Uri.parse(
        "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
      ),
      tag: MediaItem(
        id: '2',
        title: 'Second',
        artUri: Uri.parse('https://picsum.photos/200'),
      ),
    ),
  ];

  Stream<PositionData> get _positionDataStream =>
      Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
        _audioPlayer.positionStream,
        _audioPlayer.bufferedPositionStream,
        _audioPlayer.durationStream,
        (position, bufferedPosition, duration) =>
            PositionData(duration ?? Duration.zero, position, bufferedPosition),
      );

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer()..setAudioSources(_playlist);
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
          onPressed: () {
            // Handle menu button press
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz),
            onPressed: () {
              // Handle search button press
            },
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(20.0),
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF144771), Color(0XFF071A2C)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            StreamBuilder<SequenceState?>(
              stream: _audioPlayer.sequenceStateStream,
              builder: (context, snapshot) {
                final sequenceState = snapshot.data;
                if (sequenceState?.sequence.isEmpty ?? true) {
                  return const SizedBox();
                }
                final metadata = sequenceState!.currentSource!.tag as MediaItem;
                return MediaMetadata(
                  imageUri: metadata.artUri.toString(),
                  title: metadata.title,
                  artist: metadata.artist ?? '',
                );
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: _audioPlayer.seekToPrevious,
                  icon: Icon(
                    Icons.skip_previous,
                    color: Colors.white,
                    size: 30,
                  ),
                ),

                IconButton(
                  onPressed: _audioPlayer.seekToNext,
                  icon: Icon(Icons.skip_next, color: Colors.white, size: 30),
                ),
              ],
            ),
            StreamBuilder<PositionData>(
              stream: _positionDataStream,
              builder: (context, snapshot) {
                final positionData = snapshot.data;
                return ProgressBar(
                  barHeight: 8.0,
                  baseBarColor: Colors.grey[600],
                  progressBarColor: Colors.red,
                  bufferedBarColor: Colors.red[200],
                  thumbColor: Colors.red,
                  thumbRadius: 8.0,
                  timeLabelTextStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                  progress: positionData?.position ?? Duration.zero,
                  buffered: positionData?.bufferedPosition ?? Duration.zero,
                  total: positionData?.duration ?? Duration.zero,
                  onSeek: _audioPlayer.seek,
                );
              },
            ),
            Controls(
              audioPlayer: _audioPlayer,
              positionDataStream: _positionDataStream,
            ),
          ],
        ),
      ),
    );
  }
}
