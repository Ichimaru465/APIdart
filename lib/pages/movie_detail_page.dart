import 'package:flutter/material.dart';
import '../services/api_services.dart';
import '../models/movie_detail_model.dart';
import '../ui/widgets/title_description_widget.dart';

class MovieDetailPage extends StatefulWidget {
  final int movieId;

  const MovieDetailPage({Key? key, required this.movieId}) : super(key: key);

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  final APIServices _apiServices = APIServices();
  MovieDetailModel? _movieDetail;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  Future<void> _loadDetail() async {
    try {
      final detail = await _apiServices.getMovieDetail(widget.movieId);
      setState(() {
        _movieDetail = detail;
        _isLoading = false;
      });
    } catch (_) {
      setState(() {
        _movieDetail = null;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = _movieDetail?.title ?? 'Detalle';
    final posterPath = _movieDetail?.posterPath ?? '';
    final backdropPath = _movieDetail?.backdropPath ?? '';

    return Scaffold(
      backgroundColor: const Color(0xff161823),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(title),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _movieDetail == null
          ? const Center(
        child: Text(
          'No se pudo cargar el detalle de la película.',
          style: TextStyle(color: Colors.white),
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeaderImage(
              backdropPath: backdropPath,
              posterPath: posterPath,
              title: title,
              popularity: _movieDetail!.popularity,
            ),
            const SizedBox(height: 16),
            TitleDescriptionWidget(
              title: "Sinopsis",
              description: _movieDetail!.overview,
            ),
            const SizedBox(height: 12),
            TitleDescriptionWidget(
              title: "Calificación",
              description:
              "${_movieDetail!.voteAverage.toStringAsFixed(1)} / 10",
            ),
            const SizedBox(height: 12),
            TitleDescriptionWidget(
              title: "Popularidad",
              description: _movieDetail!.popularity.toStringAsFixed(1),
            ),
            const SizedBox(height: 12),
            TitleDescriptionWidget(
              title: "Fecha de estreno",
              description: _movieDetail!.release_date,
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderImage extends StatelessWidget {
  final String backdropPath;
  final String posterPath;
  final String title;
  final double popularity;

  const _HeaderImage({
    Key? key,
    required this.backdropPath,
    required this.posterPath,
    required this.title,
    required this.popularity,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (backdropPath.isNotEmpty)
            Image.network(
              "https://image.tmdb.org/t/p/w780$backdropPath",
              fit: BoxFit.cover,
            )
          else if (posterPath.isNotEmpty)
            Image.network(
              "https://image.tmdb.org/t/p/w500$posterPath",
              fit: BoxFit.cover,
            )
          else
            Container(
              color: const Color(0xff1E1F2E),
              child: const Icon(Icons.movie, color: Colors.grey, size: 48),
            ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                  colors: [
                    Colors.black.withOpacity(0.6),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 16,
            bottom: 12,
            right: 16,
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

