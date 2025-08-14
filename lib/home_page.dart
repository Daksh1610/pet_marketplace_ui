import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'details_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Map<String, String>> animals = [
    {
      "name": "Dogs",
      "image":
          "https://cdn.pixabay.com/photo/2020/03/31/19/20/dog-4988985_640.jpg",
      "price": "\$200",
    },
    {
      "name": "Rabbits",
      "image": "https://images.unsplash.com/photo-1548199973-03cce0bbc87b",
      "price": "\$180",
    },
    {
      "name": "Cats",
      "image": "https://images.unsplash.com/photo-1518791841217-8f162f1e1131",
    },
  ];

  final List<Map<String, String>> smallAnimals = [
    {
      "name": "Puppy Max",
      "image":
          "https://images.unsplash.com/photo-1507146426996-ef05306b995a?auto=format&fit=crop&w=600&q=80",
      "price": "\$200",
    },
    {
      "name": "Cat Chip",
      "image":
          "https://images.unsplash.com/photo-1592194996308-7b43878e84a6?auto=format&fit=crop&w=600&q=80",
      "price": "\$180",
    },
    {
      "name": "Kitten Bella",
      "image":
          "https://plus.unsplash.com/premium_photo-1666777247416-ee7a95235559?q=80&w=774&auto=format&fit=crop&ixlib=rb-4.1.0",
      "price": "\$150",
    },
    {
      "name": "Rabbit Fluffy",
      "image":
          "https://media.istockphoto.com/id/1683134323/photo/white-brown-baby-bunny-standing-in-the-grass-and-looking-at-the-camera-with-nature-blurred-in.jpg?s=612x612&w=0&k=20&c=2HeLoeXkLnskqSq-SmkGSJDNAkLUssWp380iQYqE0v0=",
      "price": "\$140",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 60.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome back,",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.sp,
                          ),
                        ),
                        Text(
                          "Daksh Verma",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    CircleAvatar(
                      radius: 25.r,
                      backgroundColor: Colors.grey.shade200,
                      child: Icon(
                        Icons.person,
                        size: 25.sp,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 25.h, horizontal: 18.w),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 7.h),
                  height: 50.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 25.w),
                      prefixIcon: Icon(
                        Icons.search,
                        size: 25.sp,
                        color: Colors.black,
                      ),
                      hintText: "Search here",
                      hintStyle: TextStyle(
                        color: Colors.black54,
                        fontSize: 18.sp,
                      ),
                      suffixIcon: Icon(
                        Icons.filter_alt_outlined,
                        color: Colors.black,
                        size: 35.sp,
                      ),
                    ),
                  ),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ...animals.asMap().entries.map((entry) {
                      final index = entry.key;
                      final animal = entry.value;
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5.w),
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                left: index == 0 ? 15.w : 1.w,
                              ),
                              child: CircleAvatar(
                                radius: 60.r,
                                backgroundImage: NetworkImage(animal["image"]!),
                              ),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              animal["name"]!,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: Row(
                  children: [
                    Text(
                      "For You",
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "See All",
                      style: TextStyle(color: Colors.grey, fontSize: 20.sp),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: SizedBox(
                  height: 400.h,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.only(top: 10.h, bottom: 80.h),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10.w,
                      mainAxisSpacing: 10.h,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: smallAnimals.length,
                    itemBuilder: (context, index) {
                      final smallAnimal = smallAnimals[index];
                      final isPuppyMax = smallAnimal["name"] == "Puppy Max";
                      return GestureDetector(
                        onTap: () {
                          if (isPuppyMax) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailsPage(),
                              ),
                            );
                          }
                        },

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.network(
                              smallAnimals[index]["image"]!,
                              fit: BoxFit.cover,
                              height: 150.h,
                              width: double.infinity,
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 8.w, top: 5.h),
                              child: Text(
                                smallAnimals[index]["name"]!,
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 8.w),
                              child: Text(
                                "New-York, USA",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 15.sp,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 8.w, top: 5.h),
                              child: Text(
                                smallAnimals[index]["price"]!,
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 14,
        unselectedFontSize: 12,
        iconSize: 25.sp,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        elevation: 4,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Catalog'),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
