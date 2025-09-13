import 'package:flutter/material.dart';
import 'package:travel_ui/destinations_card.dart';
import 'package:travel_ui/trending_packages.dart';

class HomeScreens extends StatelessWidget {
  const HomeScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: Positioned.fill(
                      child: Image.asset(
                        'assets/images/Dhaka.webp',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned.fill(child: Container(color: Colors.black45)),
                  Positioned(
                    left: 15,
                    bottom: 15,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Explore the world',
                          style: TextStyle(fontSize: 25, color: Colors.white),
                        ),
                        SizedBox(
                          width: 260,
                          child: TextField(
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              hintText: 'Search destination',
                              prefixIcon: Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              //Top destinations
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  'Top destinations',

                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 270,

                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GridView.count(
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    crossAxisCount: 2,
                    childAspectRatio: 1.6,
                    children: [
                      DestinationsCard(
                        title: 'Dhaka',
                        image:
                            'https://i0.wp.com/mytravelation.com/wp-content/uploads/2023/11/Dhaka.jpeg',
                      ),
                      DestinationsCard(
                        title: 'khulna',
                        image:
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWokm1-JzFYnAiaza9HJNZu56Si3LB-f4Xq11M07vRFjjyMiHmg2hSjVVRICPdRzYAeiQ&usqp=CAU',
                      ),
                      DestinationsCard(
                        title: 'Borisal',
                        image:
                            'https://www.shutterstock.com/image-photo/aerial-view-barguna-zila-sadar-600nw-2378779971.jpg',
                      ),
                      DestinationsCard(
                        title: "Cox's Bazar",
                        image:
                            'https://media.licdn.com/dms/image/v2/D4D12AQFEiDqmK8IE9Q/article-cover_image-shrink_720_1280/article-cover_image-shrink_720_1280/0/1655648195177?e=2147483647&v=beta&t=14XPHr05V2PHZoIc_nsAeWUzz5weNLg2g6BRNJSKRSo',
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  'Trending Packages',
                  style: TextStyle(fontSize: 20),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(10.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 100,
                  child: TrendingPackages(
                    image:
                        'https://live.staticflickr.com/1722/42660591912_f9f97356ab_h.jpg',
                    day: 5,
                    night: 4,
                    price: 400,
                    tourname: 'Bogura',
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(10.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 100,
                  child: TrendingPackages(
                    image:
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrlBB6aoW4AvlBmUTFI5IWVs0JCl1oPm-vK1Jcl7a0ln8lZTDhTVHbOBj4s7-1mII7pAQ&usqp=CAU',
                    day: 5,
                    night: 4,
                    price: 420,
                    tourname: 'Tangail',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 100,
                  child: TrendingPackages(
                    day: 5,
                    image:
                        'data:image/jpeg;base64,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',
                    night: 4,
                    price: 220,
                    tourname: 'Gopalpur',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
