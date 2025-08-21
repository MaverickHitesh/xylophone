import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class CommonWidget extends StatelessWidget {
  const CommonWidget({super.key, required this.color, required this.audioNumber});

  final Color color;
  final int audioNumber;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final player = AudioPlayer();
        player.play(AssetSource('assets_note$audioNumber.wav'));
      },
      child: Container(
        height: MediaQuery.of(context).size.height / 7,
        width: MediaQuery.of(context).size.width,
        color: color,
      ),
    );
  }
}