import 'package:flutter/material.dart';
import 'package:mobile_coffee_shop/data/home_data_source.dart';
import 'package:mobile_coffee_shop/theme/app_theme.dart';
import 'package:mobile_coffee_shop/views/home_background.dart';
import 'package:mobile_coffee_shop/views/location_widget.dart';
import 'package:mobile_coffee_shop/views/my_category_button.dart';
import 'package:mobile_coffee_shop/views/my_home_banner.dart';
import 'package:mobile_coffee_shop/views/my_search_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final HomeDataSource homeDataSource = HomeDataSource();
  int selectedCategory = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          HomeBackground(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 50),
                LocationWidget(),
                SizedBox(height: 24),
                MySearchWidget(),
                SizedBox(height: 24),
                MyHomeBanner(),
                SizedBox(height: 24),
                SizedBox(
                  height: 35,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: homeDataSource.categories.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      return MyCategoryButton(
                        category: homeDataSource.categories[index],
                        isSelected: selectedCategory == index,
                        onTap: () {
                          setState(() {
                            selectedCategory = index;
                          });
                        },
                      );
                    },
                  ),
                ),
                Expanded(
                  child: GridView.builder(
                    itemCount: homeDataSource.proudcts.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1 / 2.4,
                      mainAxisSpacing: 24,
                      crossAxisSpacing: 15,
                    ),
                    itemBuilder: (context, index) {
                      final proudcts = homeDataSource.proudcts[index];

                      return Container(
                        padding: EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(8),
                              child: Image.asset(proudcts.image),
                            ),
                            SizedBox(height: 8),
                            Text(
                              proudcts.name,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              proudcts.type,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "\$${proudcts.price}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Container(

                                  height: 32,
                                  width: 32,
                                  decoration: BoxDecoration(
                                    color: MyColor.primaryColor,
                                    borderRadius: BorderRadius.circular(6),

                                  ),
                                  child: IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.plus_one),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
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
