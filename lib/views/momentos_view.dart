import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class MomentosView extends StatefulWidget {
  const MomentosView({final Key? key}) : super(key: key);

  @override
  State<MomentosView> createState() => _MomentosViewState();
}

class _MomentosViewState extends State<MomentosView> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    try {
      // Inicializa el video desde los assets locales
      _videoPlayerController = VideoPlayerController.asset('assets/videos/momento.mp4');
      await _videoPlayerController.initialize();

      // Configura Chewie para proveer los controles interactivos avanzados
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        autoPlay: false,
        looping: false,
        aspectRatio: _videoPlayerController.value.aspectRatio,
        allowFullScreen: true,
        showControls: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: const Color(0xFF0D47A1),
          handleColor: Colors.amber,
          backgroundColor: Colors.grey,
          bufferedColor: Colors.white30,
        ),
      );
      setState(() {});
    } catch (e) {
      setState(() {
        _hasError = true;
      });
    }
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(final BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Donde nace una Estrella!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0D47A1),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Momento donde Sawamura poncha a el mejor bateador del torneo de verano Todoroki con una Fastball',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          
          // Contenedor del Reproductor de Video
          Expanded(
            child: Card(
              elevation: 4,
              color: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: _hasError
                    ? const Center(
                        child: Text(
                          'Error al cargar el video.\nAsegúrate de tener momento.mp4 en assets/videos/',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                    : _chewieController != null &&
                            _chewieController!.videoPlayerController.value.isInitialized
                        ? Chewie(controller: _chewieController!)
                        : const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircularProgressIndicator(color: Colors.white),
                                SizedBox(height: 15),
                                Text(
                                  'Cargando video...',
                                  style: TextStyle(color: Colors.white70),
                                )
                              ],
                            ),
                          ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}