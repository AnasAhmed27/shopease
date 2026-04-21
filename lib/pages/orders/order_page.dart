import 'package:flutter/material.dart';
import 'package:shopease/pages/orders/completed/completed.dart';
import 'package:shopease/pages/orders/ongoing/ongoing.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          title: Text("Orders"),
          bottom: TabBar(
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: [
              Tab(
                text: "Ongoing",
              ),
              Tab(
                text: "Completed",
              ),
            ],
          ),
        ),

        body: TabBarView(
          children: [
            OngoingOrdersPage(),
            CompletedOrdersPage()
          ],
        ),

      ),
    );
  }
}