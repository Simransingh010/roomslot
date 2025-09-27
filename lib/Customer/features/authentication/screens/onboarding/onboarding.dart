// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hill_quest/Customer/bloc/base_bloc.dart';
// import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
// import 'package:hill_quest/Customer/features/authentication/screens/onboarding/widgets/shimmer_effect.dart';
// import 'package:hill_quest/common.dart';
// import 'package:hill_quest/utils/constants/sizes.dart';
// import 'package:hill_questautils/constants/sizes.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:hill_quest/utils/helpers/helper_functions.dart';
// import 'package:flutter_cache_manager/flutter_cache_manager.dart';
// import 'package:shimmer/shimmer.dart';
// import 'package:lottie/lottie.dart';

// class OnBoardingScreen extends StatefulWidget {
//   const OnBoardingScreen({super.key});

//   @override
//   State<OnBoardingScreen> createState() => _OnBoardingScreenState();
// }

// class _OnBoardingScreenState extends State<OnBoardingScreen> {
//   final BaseBloc boardingBloc = BaseBloc();
//   bool _isProcessing = true;

//   @override
//   void initState() {
//     super.initState();
//     _initializeData();
//   }

//   Future<void> _initializeData() async {
//     // Start fetching onboarding data
//     boardingBloc.add(OnBoardingEvents());

//     // Simulate processing time if needed
//     await Future.delayed(Duration(seconds: 2));

//     // Navigate to the next screen
//     _handleGetStarted();
//   }

//   void _handleGetStarted() {
//     setState(() => _isProcessing = false);
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (context) => const MyBottomNavigationBar()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final dark = RHelperFunctions.isDarkMode(context);

//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               dark
//                   ? Theme.of(context).primaryColor.withOpacity(0.3)
//                   : Theme.of(context).primaryColor.withOpacity(0.1),
//               dark ? Colors.grey[900]! : Colors.white,
//             ],
//           ),
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.all(RSizes.defaultSpace),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 _buildImageContainer(),
//                 SizedBox(height: RSizes.spaceBtwSections),
//                 _buildTitle(dark),
//                 SizedBox(height: RSizes.spaceBtwItems),
//                 _buildDescription(),
//                 SizedBox(height: RSizes.spaceBtwItems),
//                 _buildLoadingAnimation(),
//                 // SizedBox(height: RSizes.spaceBtwItems),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildImageContainer() {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(24.0),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             spreadRadius: 2,
//             blurRadius: 10,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       width: MediaQuery.of(context).size.width * 0.85,
//       height: MediaQuery.of(context).size.height * 0.4,
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(24.0),
//         child: BlocBuilder<BaseBloc, BaseState>(
//           bloc: boardingBloc,
//           builder: (context, state) {
//             if (state is BaseLoadingState) {
//               return ShimmerLoadingEffect();
//             } else if (state is OnboardingSuccessState) {
//               return CachedNetworkImage(
//                 imageUrl: state.onboardingResponseModel.onboardingScreenData!
//                     .uploadRelatedDoc![0],
//                 fit: BoxFit.cover,
//                 cacheManager: DefaultCacheManager(),
//                 fadeInDuration: Duration(milliseconds: 250),
//                 fadeOutDuration: Duration(milliseconds: 250),
//                 memCacheWidth: 1024,
//                 memCacheHeight: 1024,
//                 placeholder: (context, url) => ShimmerLoadingEffect(),
//                 errorWidget: (context, url, error) =>
//                     ErrorDisplay(error: error.toString()),
//               );
//             } else {
//               return Container();
//             }
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildTitle(bool dark) {
//     return Text(
//       'Welcome to HillQuest',
//       style: Theme.of(context).textTheme.headlineMedium!.copyWith(
//         fontWeight: FontWeight.bold,
//         color: dark ? Colors.white : Theme.of(context).primaryColor,
//         letterSpacing: 1.2,
//         shadows: [
//           Shadow(
//             blurRadius: 10,
//             color: dark
//                 ? Colors.white.withOpacity(0.3)
//                 : Colors.black.withOpacity(0.3),
//             offset: Offset(2, 2),
//           ),
//         ],
//       ),
//       textAlign: TextAlign.center,
//     );
//   }

//   Widget _buildDescription() {
//     return Text(
//       'Elevate your brand visibility with our diverse advertising Hoardings and LED screens.',
//       style: Theme.of(context).textTheme.bodyLarge!.copyWith(
//             color: Colors.grey[700],
//             height: 1.5,
//             fontWeight: FontWeight.w500,
//           ),
//       textAlign: TextAlign.center,
//     );
//   }

//   Widget _buildLoadingAnimation() {
//     return _isProcessing
//         ? Lottie.asset(
//             'assets/onboarding_loading.json',
//             width: 100,
//             height: 100,
//             fit: BoxFit.cover,
//           )
//         : SizedBox.shrink();
//   }
// }

// class ErrorDisplay extends StatelessWidget {
//   final String error;

//   const ErrorDisplay({super.key, required this.error});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Icon(Icons.error, color: Colors.red, size: 40),
//         SizedBox(height: 10),
//         Text(
//           'Error: $error',
//           textAlign: TextAlign.center,
//           style: TextStyle(color: Colors.red),
//         ),
//       ],
//     );
//   }
// }
