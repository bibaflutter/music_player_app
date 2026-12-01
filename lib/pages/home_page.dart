import 'package:flutter/material.dart';
import 'package:music_player_app/components/my_drawer.dart';
import 'package:music_player_app/models/playlist_provider.dart';
import 'package:music_player_app/models/song.dart';
import 'package:music_player_app/pages/song_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // get the playlist provider
  late PlaylistProvider playlistProvider;

  @override
  void initState() {
    super.initState();

    // get the playlist provider
    playlistProvider = Provider.of<PlaylistProvider>(context, listen: false);
  }

  // go to a song
  void goToSong(int songIndex) {
    // update current song index
    playlistProvider.currentSongIndex = songIndex;

    // navigate to song page
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SongPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,

      appBar: AppBar(
        title: Text(
          'P L A Y L I S T',
        ),
      ),

      drawer: MyDrawer(),

      body: Consumer<PlaylistProvider>(
        builder: (context, value, child) {

          // GET THE PLAYLIST
          final List<Song> playlist = value.playlist;

          // RETURN LIST VIEW UI
          return ListView.builder(
            itemCount: playlist.length,
            itemBuilder: (context, index) {

              // get individual song
              final Song song = playlist[index];

              // return the list tile UI
              return ListTile(
                title: Text(
                  song.songName,
                ),
                subtitle: Text(
                  song.artistName,
                ),
                leading: Image.asset(
                  song.albimArtImagePath,
                  width: 50,
                ),
                onTap: () => goToSong(index),
              );
            },
          );
        },
      ),
    );
  }
}