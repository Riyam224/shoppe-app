// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:shoppe/features/home/presentation/widgets/announcement_card.dart';
import 'package:shoppe/features/home/presentation/widgets/categories_grid.dart';
import 'package:shoppe/features/home/presentation/widgets/flash_sale_header.dart';
import 'package:shoppe/features/home/presentation/widgets/flash_sales_grid.dart';
import 'package:shoppe/features/home/presentation/widgets/most_popular_list_view.dart';
import 'package:shoppe/features/home/presentation/widgets/my_activity_row.dart';
import 'package:shoppe/features/home/presentation/widgets/my_order_row.dart';
import 'package:shoppe/features/home/presentation/widgets/new_items_bar.dart';
import 'package:shoppe/features/home/presentation/widgets/product_list.dart';
import 'package:shoppe/features/home/presentation/widgets/recent_viewed_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // todo dynamic
              MyActivityRow(),
              SizedBox(height: 22),
              Text(
                'Hello, Romina!',
                style: TextStyle(
                  color: const Color(0xFF202020),
                  fontSize: 28,
                  fontFamily: 'Raleway',
                  fontWeight: FontWeight.w700,
                  height: 1.29,
                  letterSpacing: -0.28,
                ),
              ),
              SizedBox(height: 10),
              AnnouncementCard(),
              SizedBox(height: 18),
              // todo static
              Text(
                'Recently viewed',
                style: TextStyle(
                  color: const Color(0xFF202020),
                  fontSize: 21,
                  fontFamily: 'Raleway',
                  fontWeight: FontWeight.w700,
                  height: 1.43,
                  letterSpacing: -0.21,
                ),
              ),
              SizedBox(height: 12),
              // todo static
              RecentViewedList(),
              SizedBox(height: 25),
              Text(
                'My Orders',
                style: TextStyle(
                  color: const Color(0xFF202020),
                  fontSize: 21,
                  fontFamily: 'Raleway',
                  fontWeight: FontWeight.w700,
                  height: 1.43,
                  letterSpacing: -0.21,
                ),
              ),
              SizedBox(height: 12),
              // todo dynamic
              MyOrdersRow(),
              SizedBox(height: 28),
              NewItems(title: 'New Items'),
              SizedBox(height: 20),
              // todo dynamic
              ProductList(),
              NewItems(title: 'Most Popular'),
              SizedBox(height: 15),
              // todo dynamic
              MostPopularProducts(),
              SizedBox(height: 27),
              NewItems(title: 'Categories'),
              // todo dynamic
              CategoryGrid(),
              SizedBox(height: 28),
              FlashSaleHeader(),
              SizedBox(height: 15),
              FlashSaleGrid(),
              SizedBox(height: 30),
              Text(
                //
                'Top Products',
                style: TextStyle(
                  color: const Color(0xFF202020),
                  fontSize: 21,
                  fontFamily: 'Raleway',
                  fontWeight: FontWeight.w700,
                  height: 1.43,
                  letterSpacing: -0.21,
                ),
              ),
              SizedBox(height: 15),
              // todo Top Products same
              RecentViewedList(),
              SizedBox(height: 30),
              Text(
                'Just For You',
                style: TextStyle(
                  color: const Color(0xFF202020),
                  fontSize: 21,
                  fontFamily: 'Raleway',
                  fontWeight: FontWeight.w700,
                  height: 1.43,
                  letterSpacing: -0.21,
                ),
              ),
              // todo just for you same as new item
              SizedBox(height: 15),
              ProductList(),
              SizedBox(height: 200),
            ],
          ),
        ),
      ),
    );
  }
}
