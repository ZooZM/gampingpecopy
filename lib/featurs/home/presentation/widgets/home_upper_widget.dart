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

        Image.asset('assets/images/home_image.png'),
      ],
    );
  }
}
