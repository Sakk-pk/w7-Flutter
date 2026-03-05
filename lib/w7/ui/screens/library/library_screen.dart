import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:w7/w7/data/repositories/songs/song_repository.dart';
import 'package:w7/w7/ui/states/player_state.dart';

import 'view_model/library_view_model.dart';
import 'widgets/library_content.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final songRepository = context.read<SongRepository>();
    final playerState = context.read<PlayerState>();

    final viewModel = LibraryViewModel(
      songRepository: songRepository,
      playerState: playerState,
    );

    return Scaffold(body: LibraryContent(viewModel: viewModel));
  }
}
