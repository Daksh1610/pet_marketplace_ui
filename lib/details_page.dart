import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Details",
          style: TextStyle(color: Colors.black, fontSize: 20.sp),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20.w),
            child: Icon(Icons.favorite, color: Colors.red, size: 25.sp),
          ),
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: 250.h,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(177, 33, 149, 243),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 5.h),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15.r),
                        child: Image.asset(
                          'assets/dog.jpeg',
                          height: 200.h,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Padding(
                        padding: EdgeInsets.only(left: 120.w, right: 120.w),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 5.r,
                              backgroundColor: Colors.black,
                            ),
                            SizedBox(width: 8.w),
                            CircleAvatar(
                              radius: 4.r,
                              backgroundColor: Colors.grey.shade300,
                            ),
                            SizedBox(width: 8.w),
                            CircleAvatar(
                              radius: 4.r,
                              backgroundColor: Colors.grey.shade300,
                            ),
                            SizedBox(width: 8.w),
                            CircleAvatar(
                              radius: 4.r,
                              backgroundColor: Colors.grey.shade300,
                            ),
                            SizedBox(width: 8.w),
                            CircleAvatar(
                              radius: 4.r,
                              backgroundColor: Colors.grey.shade300,
                            ),
                            SizedBox(width: 8.w),
                            CircleAvatar(
                              radius: 4.r,
                              backgroundColor: Colors.grey.shade300,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Puppy Morti",
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "\$200",
                      style: TextStyle(fontSize: 24.sp, color: Colors.black),
                    ),
                  ],
                ),
                SizedBox(height: 5.h),
                Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.grey, size: 20.sp),
                    SizedBox(width: 5.w),
                    Text(
                      "New York, USA",
                      style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Container(
                      width: 105.w,
                      padding: EdgeInsets.all(10.r),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.male_outlined,
                            size: 30.sp,
                            color: Colors.black,
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            "male",
                            style: TextStyle(
                              fontSize: 18.sp,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Container(
                      width: 105.w,
                      padding: EdgeInsets.all(10.r),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.calendar_month,
                            size: 30.sp,
                            color: Colors.black,
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            "1 year",
                            style: TextStyle(
                              fontSize: 18.sp,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Container(
                      width: 105.w,
                      padding: EdgeInsets.all(10.r),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.monitor_weight_outlined,
                            size: 30.sp,
                            color: Colors.black,
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            "6 kg",
                            style: TextStyle(
                              fontSize: 18.sp,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Text(
                  "Meet Mortly, an adorable little puppy with a curious and playful personality. His soft fur and big, bright eyes melt everyone's heart, and he loves to explore the world around him.",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20.h),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo[900],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25.r),
                    ),
                    minimumSize: Size(double.infinity, 50.h),
                    padding: EdgeInsets.symmetric(
                      vertical: 15.h,
                      horizontal: 30.w,
                    ),
                  ),
                  child: Text(
                    "Message seller",
                    style: TextStyle(fontSize: 18.sp, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
