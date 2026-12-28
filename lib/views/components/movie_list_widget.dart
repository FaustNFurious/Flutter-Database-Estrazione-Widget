//import 'package:estrazione_widget/models/movie.dart';
import 'package:estrazione_widget/viewmodels/movie_view_model.dart';
import 'package:estrazione_widget/views/components/movie_card.dart';
//import 'package:estrazione_widget/views/components/movie_form_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class MovieListWidget extends StatefulWidget {
  const MovieListWidget({super.key});

  @override
  State<MovieListWidget> createState() => _MovieListWidgetState();
}

class _MovieListWidgetState extends State<MovieListWidget> {
  @override
  Widget build(BuildContext context) {

    final viewModel = context.watch<MovieViewModel>();
    final movies = viewModel.movies;

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return MovieCard(movie: movie);
            }
          ),
        ),
      ],
    );
  }
}
