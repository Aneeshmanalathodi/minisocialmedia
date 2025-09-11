import 'package:flutter/material.dart';
import 'package:minisocialmediafeed/domain/entities/postentity.dart';
import 'package:video_player/video_player.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:visibility_detector/visibility_detector.dart';

class MediaWidget extends StatefulWidget {
  final String mediaUrl;
  final MediaType mediaType;

  const MediaWidget({
    super.key,
    required this.mediaUrl,
    required this.mediaType,
  });

  @override
  State<MediaWidget> createState() => _MediaWidgetState();
}

class _MediaWidgetState extends State<MediaWidget> {
  VideoPlayerController? _videoController;
  bool _isVideoPlaying = false;

  @override
  void initState() {
    super.initState();
    if (widget.mediaType == MediaType.video) {
      _initializeVideoPlayer();
    }
  }

  void _initializeVideoPlayer() {
    _videoController = VideoPlayerController.network(widget.mediaUrl)
      ..initialize().then((_) {
        setState(() {});
        _videoController!.setLooping(true);
      });
  }

  void _playPauseVideo() {
    if (_videoController!.value.isPlaying) {
      _videoController!.pause();
      setState(() {
        _isVideoPlaying = false;
      });
    } else {
      _videoController!.play();
      setState(() {
        _isVideoPlaying = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.mediaType == MediaType.image) {
      return CachedNetworkImage(
        imageUrl: widget.mediaUrl,
        placeholder: (context, url) => Container(
          height: 200,
          color: Colors.grey[300],
          child: const Center(child: CircularProgressIndicator()),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
        fit: BoxFit.cover,
      );
    } else {
      return VisibilityDetector(
        key: Key(widget.mediaUrl),
        onVisibilityChanged: (visibilityInfo) {
          if (visibilityInfo.visibleFraction == 0 && _videoController != null) {
            _videoController!.pause();
            setState(() {
              _isVideoPlaying = false;
            });
          }
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            _videoController != null && _videoController!.value.isInitialized
                ? AspectRatio(
                    aspectRatio: _videoController!.value.aspectRatio,
                    child: VideoPlayer(_videoController!),
                  )
                : Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: const Center(child: CircularProgressIndicator()),
                  ),
            Positioned.fill(
              child: IconButton(
                icon: Icon(
                  _isVideoPlaying ? Icons.pause : Icons.play_arrow,
                  size: 50,
                  color: Colors.white.withOpacity(0.7),
                ),
                onPressed: _playPauseVideo,
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }
}