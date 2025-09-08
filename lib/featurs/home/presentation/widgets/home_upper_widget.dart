import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeUpperWidget extends StatelessWidget {
  const HomeUpperWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> banks = [
      {
        'name': 'Bank of America',
        'logo':
            'https://upload.wikimedia.org/wikipedia/commons/4/4f/Bank_of_America_logo.svg',
      },
      {
        'name': 'JPMorgan Chase',
        'logo':
            'https://upload.wikimedia.org/wikipedia/commons/0/04/JPMorgan_Chase-Logo.svg',
      },
      {
        'name': 'Wells Fargo',
        'logo':
            'https://upload.wikimedia.org/wikipedia/commons/b/bf/Wells_Fargo_Bank.svg',
      },
      {
        'name': 'Citibank',
        'logo':
            'https://upload.wikimedia.org/wikipedia/commons/5/5c/Citibank.svg',
      },
      {
        'name': 'HSBC',
        'logo':
            'https://upload.wikimedia.org/wikipedia/commons/6/63/HSBC_logo_%282018%29.svg',
      },
      {
        'name': 'Goldman Sachs',
        'logo':
            'https://upload.wikimedia.org/wikipedia/commons/0/01/Goldman_Sachs.svg',
      },
      {
        'name': 'Barclays',
        'logo':
            'https://upload.wikimedia.org/wikipedia/commons/8/8d/Barclays_logo.svg',
      },
    ];

    return Column(
      children: [
        SizedBox(height: 20.h),
        const Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(width: 20),
            Text(
              'Popular Banks ',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
            // Text('See more'),
          ],
        ),
        Center(
          child: CarouselSlider(
            options: CarouselOptions(
              height: 110,
              enlargeCenterPage: false,
              autoPlay: false,
              aspectRatio: 16 / 9,
              autoPlayCurve: Curves.fastOutSlowIn,
              enableInfiniteScroll: true,
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              viewportFraction: 0.5,
            ),
            items: banks.map((bank) {
              return Builder(
                builder: (BuildContext context) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 5,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Image.network(
                            //   bank['logo']!,
                            //   height: 50,
                            //   width: 200,
                            //   fit: BoxFit.contain,
                            //
                            // ),
                            const SizedBox(height: 10),
                            Text(
                              bank['name']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: CarouselSlider.builder(
            itemCount: 5,
            itemBuilder: (BuildContext context, int itemIndex, int) {
              return Center(
                child: Image.asset(
                  'assets/images/card2.png',
                  fit: BoxFit.cover,
                ),
              );
            },
            options: CarouselOptions(
              height: 400.0.h,
              aspectRatio: 16 / 9,
              viewportFraction: 0.8,
              autoPlay: false,
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: true,
              enlargeFactor: 0.3,
            ),
          ),
        ),

        //   CustomCarousel(
        //   list: state.movieResponse,
        //   isLoading: false,
        // );
        // } else if (state is GetMoviesDataError) {
        //   return Text(state.message, style: K.yellowCardTextStyle);
        // } else {
        //   return Container();
        // }
        // },
        // ),
        // ),

        // Expanded(child: SizedBox()),
        // K.sizedBoxH10,
        // Padding(
        //   padding: EdgeInsets.all(10.sp),
        //   child: Column(
        //     children: [
        //       Row(
        //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //         children: [
        //           Text(
        //             'Pay In',
        //             style: K.blackCardBoldTextStyle,
        //           ),
        //           GestureDetector(
        //             child: const Icon(
        //               Icons.tune,
        //               color: Colors.black,
        //             ),
        //             onTap: () {
        //               final cubit = context.read<QRCubit>();
        //               NavigationHelper.navigateTo(
        //                   context, AppPaths.allMoviesScreen,
        //                   arguments: cubit.res);
        //             },
        //           ),
        //         ],
        //       ),
        //       K.sizedBoxH20,
        //       Container(
        //         padding: EdgeInsets.all(12.sp),
        //         margin: EdgeInsets.only(bottom: 10.sp),
        //         decoration: K.profileCardsBoxDecoration,
        //         child: Row(
        //           crossAxisAlignment: CrossAxisAlignment.center,
        //           children: [
        //             Container(
        //               width: 40.w,
        //               height: 40.h,
        //               padding: EdgeInsets.all(5.sp),
        //               decoration: BoxDecoration(
        //                   borderRadius:
        //                       BorderRadius.all(Radius.circular(10.r)),
        //                   color: const Color(0xff0322653)),
        //               child: Icon(listOfOptions[0].icon, size: 20.sp),
        //             ),
        //             K.sizedBoxW20,
        //             Text(
        //               listOfOptions[0].text,
        //               style: TextStyle(
        //                   color: Colors.black,
        //                   fontWeight: FontWeight.bold,
        //                   fontSize: 15.sp),
        //             ),
        //             Spacer(),
        //             Text(
        //               listOfOptions[0].amount ?? '',
        //               style: TextStyle(
        //                   color: Colors.green,
        //                   fontWeight: FontWeight.bold,
        //                   fontSize: 15.sp),
        //             ),
        //           ],
        //         ),
        //       ),
        //       SizedBox(
        //         height: 5.h,
        //       ),
        //       Container(
        //         padding: EdgeInsets.all(12.sp),
        //         margin: EdgeInsets.only(bottom: 10.sp),
        //         decoration: K.profileCardsBoxDecoration,
        //         child: Row(
        //           crossAxisAlignment: CrossAxisAlignment.center,
        //           children: [
        //             Container(
        //               width: 40.w,
        //               height: 40.h,
        //               padding: EdgeInsets.all(5.sp),
        //               decoration: BoxDecoration(
        //                   borderRadius:
        //                       BorderRadius.all(Radius.circular(10.r)),
        //                   color: Color(0xff000000)),
        //               child: Icon(listOfOptions[1].icon, size: 20.sp),
        //             ),
        //             K.sizedBoxW20,
        //             Text(
        //               'Total Entries',
        //               style: TextStyle(
        //                   color: Colors.black,
        //                   fontWeight: FontWeight.bold,
        //                   fontSize: 15.sp),
        //             ),
        //             Spacer(),
        //             Text(
        //               '5,929,556.27',
        //               style: TextStyle(
        //                   color: Colors.green,
        //                   fontWeight: FontWeight.bold,
        //                   fontSize: 15.sp),
        //             ),
        //           ],
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
        Image.asset('assets/images/home_image.png'),
      ],
    );
  }
}
