import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/constants/app_colors.dart';
import 'package:movie_app/features/movie/presentation/screens/movie_trailer_screen.dart';
import 'package:movie_app/features/ticket/presentation/screens/ticket_booking_screen.dart';
import 'package:provider/provider.dart';
import 'package:movie_app/core/constants/app_constants.dart';
import 'package:movie_app/core/widgets/app_loading_widget.dart';
import 'package:movie_app/core/widgets/app_error_widget.dart';
import 'package:movie_app/core/utils/date_utils.dart';
import 'package:movie_app/features/movie/data/models/movie_details.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';
import 'package:movie_app/features/movie/presentation/providers/movie_provider.dart';

class MovieDetailScreen extends StatefulWidget {
  final Movie movie;

  const MovieDetailScreen({Key? key, required this.movie}) : super(key: key);

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieProvider>().fetchMovieDetails(widget.movie.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<MovieProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading || provider.selectedMovie == null) {
            return const AppLoadingWidget(message: 'Loading movie details...');
          } else if (provider.error != null) {
            return AppErrorWidget(
              errorMessage: provider.error!,
              onRetry: () => provider.fetchMovieDetails(widget.movie.id),
            );
          }

          final MovieDetails movieDetails = provider.selectedMovie!;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                leading: IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: Icon(Icons.arrow_back_ios_new, color: whiteColor),
                ),
                title: Text(
                  'Watch',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: whiteColor),
                ),
                expandedHeight: 370.h,
                pinned: true,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    children: [
                      Positioned.fill(
                        child: CachedNetworkImage(
                          imageUrl:
                              '${AppConstants.tmdbImageBaseUrl}/${AppConstants.imageSizeOriginal}${movieDetails.backdropPath}',
                          fit: BoxFit.cover,
                          width: double.infinity,
                          placeholder:
                              (context, url) => const Center(
                                child: CircularProgressIndicator(),
                              ),
                          errorWidget:
                              (context, url, error) => const Icon(
                                Icons.broken_image,
                                size: 60,
                                color: Colors.grey,
                              ),
                        ),
                      ),

                      Positioned(
                        bottom: 20.h,
                        left: AppConstants.defaultPadding.w,
                        right: AppConstants.defaultPadding.w,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              movieDetails.title,
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(color: yellowColor),
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              'In Theaters ${AppDateUtils.formatDate(DateTime.parse(movieDetails.releaseDate), format: 'MMMM dd, yyyy')}',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: whiteColor),
                            ),
                            SizedBox(height: 8.h),
                            SizedBox(
                              width: 200.w,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) => TicketBookingScreen(
                                            movie: widget.movie,
                                          ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: skyBlueColor,
                                  foregroundColor: whiteColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),

                                child: Text(
                                  'Get Tickets',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: whiteColor,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: AppConstants.defaultPadding.w),
                            SizedBox(
                              width: 200.w,
                              child: OutlinedButton.icon(
                                // onPressed: () async{
                                //   log("trailerUrl: ${provider.trailerUrl}");
                                //   if (provider.trailerUrl != null && provider.trailerUrl!.isNotEmpty) {
                                //     Navigator.push(
                                //       context,
                                //       MaterialPageRoute(
                                //         fullscreenDialog: true,
                                //         builder: (_) => TrailerPlayerScreen(
                                //           youtubeUrl: provider.trailerUrl ?? "",
                                //         ),
                                //       ),
                                //     );
                                //   } else {
                                //     ScaffoldMessenger.of(context).showSnackBar(
                                //       const SnackBar(content: Text('Trailer not available')),
                                //     );
                                //   }
                                // },
                                onPressed: () async {
                                  final url = await context
                                      .read<MovieProvider>()
                                      .fetchMovieTrailer(widget.movie.id);

                                  if (url != null && context.mounted) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => TrailerPlayerScreen(youtubeUrl: url),
                                      ),
                                    );
                                  }
                                },
                                icon: Icon(
                                  Icons.play_arrow,
                                  size: 20.w,
                                  color: whiteColor,
                                ),
                                label: Text(
                                  'Watch Trailer',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: whiteColor,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor:
                                      Theme.of(context).colorScheme.primary,
                                  side: BorderSide(color: skyBlueColor),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(AppConstants.defaultPadding.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16.h),
                      // Genres
                      Text(
                        'Genres',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      SizedBox(height: 8.h),
                      Wrap(
                        spacing: 8.w,
                        children:
                            movieDetails.genres
                                .map(
                                  (genre) => Chip(
                                    label: Text(
                                      genre.name,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall?.copyWith(
                                        fontSize: 12,
                                        color: whiteColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    backgroundColor:
                                        colorList[genre.id % colorList.length],
                                    shape: RoundedRectangleBorder(
                                      side: BorderSide.none,
                                      borderRadius: BorderRadius.circular(20.r),
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                      SizedBox(height: AppConstants.defaultPadding.h),
                      // Overview
                      Text(
                        'Overview',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        movieDetails.overview,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12.sp,
                          color: greyColor,
                        ),
                      ),
                      SizedBox(height: AppConstants.defaultPadding.h),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
