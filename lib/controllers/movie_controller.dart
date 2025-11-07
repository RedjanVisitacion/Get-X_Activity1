import 'package:get/get.dart';
import 'package:getx/models/movie_models.dart';

class MovieController extends GetxController {
  var movies = <Movie>[].obs;
  var isLoading = false.obs;
  var selectedMovie = Rx<Movie?>(null);

  @override
  void onInit() {
    super.onInit();
    loadMovies();
  }

  void loadMovies() {
    isLoading.value = true;
    
    // Simulate API delay
    Future.delayed(const Duration(seconds: 1), () {
      movies.assignAll(_generateSampleMovies());
      isLoading.value = false;
    });
  }

  void selectMovie(Movie movie) {
    selectedMovie.value = movie;
    Get.toNamed('/movie-detail');
  }

  List<Movie> getMoviesByCategory(String category) {
    return movies.where((movie) => movie.category == category).toList();
  }

  List<String> get categories {
    return movies.map((movie) => movie.category).toSet().toList();
  }

  List<Movie> _generateSampleMovies() {
    return [
      // Action Movies
      Movie(
        id: '1',
        title: 'GetX: State Revolution',
        description: 'Experience the power of state management with GetX. This movie takes you through the journey of reactive programming and how GetX simplifies Flutter development.',
        imageUrl: 'https://images.unsplash.com/photo-1536431311719-398b6704d4cc?w=400',
        rating: 9.2,
        year: 2023,
        genres: ['Action', 'Programming', 'Dart'],
        duration: '2h 18m',
        category: 'Action',
      ),
      Movie(
        id: '2',
        title: 'Dependency Injection',
        description: 'Learn how GetX makes dependency injection simple and efficient. No more complex setup, just pure productivity.',
        imageUrl: 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=400',
        rating: 8.9,
        year: 2023,
        genres: ['Action', 'Programming', 'Flutter'],
        duration: '1h 45m',
        category: 'Action',
      ),
      Movie(
        id: '3',
        title: 'Route Management',
        description: 'Navigate through your app with ease. GetX route management makes navigation simple and powerful.',
        imageUrl: 'https://images.unsplash.com/photo-1542831371-29b0f74f9713?w=400',
        rating: 9.0,
        year: 2023,
        genres: ['Action', 'Navigation', 'Mobile'],
        duration: '1h 55m',
        category: 'Action',
      ),

      // Comedy Movies
      Movie(
        id: '4',
        title: 'GetX Comedy Special',
        description: 'Laugh your way through Flutter development with GetX. Making programming fun and enjoyable.',
        imageUrl: 'https://images.unsplash.com/photo-1543536448-d209d2d13a1c?w=400',
        rating: 8.7,
        year: 2023,
        genres: ['Comedy', 'Programming', 'Fun'],
        duration: '1h 30m',
        category: 'Comedy',
      ),
      Movie(
        id: '5',
        title: 'Reactive Programming Fun',
        description: 'Discover the humorous side of reactive programming with GetX. Observables and streams have never been this entertaining.',
        imageUrl: 'https://images.unsplash.com/photo-1511988617509-a57c8a288659?w=400',
        rating: 8.5,
        year: 2023,
        genres: ['Comedy', 'Reactive', 'Dart'],
        duration: '1h 40m',
        category: 'Comedy',
      ),

      // Drama Movies
      Movie(
        id: '6',
        title: 'The GetX Story',
        description: 'The dramatic journey of how GetX became the most loved state management solution for Flutter developers worldwide.',
        imageUrl: 'https://images.unsplash.com/photo-1486312338219-ce68d2c6f44d?w=400',
        rating: 9.1,
        year: 2023,
        genres: ['Drama', 'Programming', 'Story'],
        duration: '2h 10m',
        category: 'Drama',
      ),
      Movie(
        id: '7',
        title: 'Performance Matters',
        description: 'A dramatic tale of performance optimization and how GetX helps build lightning-fast Flutter applications.',
        imageUrl: 'https://images.unsplash.com/photo-1555066931-b071a7823d0c?w=400',
        rating: 8.8,
        year: 2023,
        genres: ['Drama', 'Performance', 'Mobile'],
        duration: '2h 5m',
        category: 'Drama',
      ),

      // Sci-Fi Movies
      Movie(
        id: '8',
        title: 'GetX: Future of Flutter',
        description: 'Explore the futuristic capabilities of GetX and how its shaping the future of cross-platform development.',
        imageUrl: 'https://images.unsplash.com/photo-1535223289827-42f1e9919769?w=400',
        rating: 9.3,
        year: 2023,
        genres: ['Sci-Fi', 'Future', 'Innovation'],
        duration: '2h 25m',
        category: 'Sci-Fi',
      ),
      Movie(
        id: '9',
        title: 'Reactive Universe',
        description: 'Journey through the reactive universe of GetX where everything is observable and life is simplified.',
        imageUrl: 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=400',
        rating: 9.0,
        year: 2023,
        genres: ['Sci-Fi', 'Reactive', 'Universe'],
        duration: '2h 15m',
        category: 'Sci-Fi',
      ),

      // Horror Movies
      Movie(
        id: '10',
        title: 'Without GetX',
        description: 'A horror story about Flutter development without GetX. Complex state management and boilerplate code everywhere!',
        imageUrl: 'https://images.unsplash.com/photo-1509248961151-e30f7b34cbcc?w=400',
        rating: 8.6,
        year: 2023,
        genres: ['Horror', 'Programming', 'Drama'],
        duration: '1h 50m',
        category: 'Horror',
      ),

      // Adventure Movies
      Movie(
        id: '11',
        title: 'GetX Adventure',
        description: 'Join the adventure of discovering all the powerful features that GetX has to offer for Flutter development.',
        imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
        rating: 9.1,
        year: 2023,
        genres: ['Adventure', 'Discovery', 'Learning'],
        duration: '2h 20m',
        category: 'Adventure',
      ),
      Movie(
        id: '12',
        title: 'Internationalization Journey',
        description: 'Travel around the world with GetX internationalization features. Making your app global has never been easier.',
        imageUrl: 'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=400',
        rating: 8.7,
        year: 2023,
        genres: ['Adventure', 'Global', 'Languages'],
        duration: '1h 55m',
        category: 'Adventure',
      ),
    ];
  }
}