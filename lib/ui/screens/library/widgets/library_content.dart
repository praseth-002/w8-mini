import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:w8mini/model/songs/song.dart';
import '../../../theme/theme.dart';
import '../../../widgets/song/song_tile.dart';
import '../view_model/library_view_model.dart';

class LibraryContent extends StatelessWidget {
  const LibraryContent({super.key});

  @override
  Widget build(BuildContext context) {
    // 1- Read the globbal song repository
    LibraryViewModel mv = context.watch<LibraryViewModel>();

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 16),
          Text("Library", style: AppTextStyles.heading),
          SizedBox(height: 50),
      
          // Expanded(
          //   child: ListView.builder(
          //     itemCount: mv.songs.length,
          //     itemBuilder: (context, index) => SongTile(
          //       song: mv.songs[index],
          //       isPlaying: mv.isSongPlaying(mv.songs[index]) ,
          //       onTap: () {
          //         mv.start(mv.songs[index]);
          //       },
          //     ),
          //   ),
          // ),
          Expanded(
            child: Builder(
              builder: (context) {
                final state = mv.songsState;

                // LOADING
                if (state.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                // ERROR
                if (state.error != null) {
                  return Center(
                    child: Text(
                      "Error loading songs",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  );
                }

                // SUCCESS
                final List<Song> songs = state.data ?? [];

                return ListView.builder(
                  itemCount: songs.length,
                  itemBuilder: (context, index) {
                    final song = songs[index];

                    return SongTile(
                      song: song,
                      isPlaying: mv.isSongPlaying(song),
                      onTap: () {
                        mv.start(song);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
