import 'package:flutter/material.dart';
import '../view_model/library_view_model.dart';

class LibraryContent extends StatelessWidget {
  final LibraryViewModel viewModel;

  const LibraryContent({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("Library"),

        Expanded(
          child: ListView(
            children: viewModel.songs.map((song) {
              return ListTile(
                title: Text(song.title),
                trailing: viewModel.isPlaying(song)
                    ? const Text("Playing")
                    : null,
                onTap: () => viewModel.play(song),
              );
            }).toList(),
          ),
        ),
        SizedBox.fromSize(),
        ElevatedButton(onPressed: viewModel.stop, child: const Text("STOP")),
      ],
    );
  }
}
