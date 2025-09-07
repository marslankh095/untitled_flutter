import 'package:flutter/material.dart';
import 'package:untitled/app_screen/order_detail_screen.dart';

class OrderScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        forceMaterialTransparency: true,
        title: Text("My Orders", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {},
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(w * 0.04),
        child: ListView(
          children: [
            orderCard(
              h: h,
              w: w,
              orderId: "58967895",
              orderDate: "June 25, 2022",
              products: [
                orderItem(
                  h: h,
                  w: w,
                  image: "assets/images/shoe.jpg",
                  title: "Mobius OG",
                  price: "\$1200",
                  qty: "1",
                  status: "Delivered",
                  statusColor: Colors.orange,
                ),
                orderItem(
                  h: h,
                  w: w,
                  image: "assets/images/shoe1.jpg",
                  title: "Air Jordan XXXIII",
                  price: "\$800",
                  qty: "1",
                  status: "Delivered",
                  statusColor: Colors.orange,
                ),
              ],
              showReorder: true,
            ),
            orderCard(
              h: h,
              w: w,
              orderId: "58967895",
              orderDate: "June 25, 2022",
              products: [
                orderItem(
                  h: h,
                  w: w,
                  image: "assets/images/shoe3.jpg",
                  title: "Air Jordan XXXIII",
                  price: "\$1150",
                  qty: "1",
                  status: "Cancelled",
                  statusColor: Colors.red,
                ),
              ],
              showReorder: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget orderCard({
    required double h,
    required double w,
    required String orderId,
    required String orderDate,
    required List<Widget> products,
    required bool showReorder,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: h * 0.02),
      padding: EdgeInsets.all(w * 0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Order ID: $orderId",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: h * 0.005),
          Text("Order Date: $orderDate", style: TextStyle(color: Colors.grey,fontSize: 14,fontWeight: FontWeight.w500)),
          SizedBox(height: h * 0.03),
          Column(children: products),
          SizedBox(height: h * 0.02),
          Row(
            mainAxisAlignment: showReorder
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.center,
            children: [
              Builder(
                builder: (context) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xfff5f5f5),
                      padding: EdgeInsets.symmetric(vertical: h * 0.015, horizontal: w * 0.1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderDetailScreen()));
                    },
                    child: Text("View Details", style: TextStyle(color: Colors.black)),
                  );
                }
              ),
              if (showReorder)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xfffeba00),
                    padding: EdgeInsets.symmetric(vertical: h * 0.015, horizontal: w * 0.1),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {},
                  child: Text("Reorder", style: TextStyle(color: Colors.white)),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget orderItem({
    required double h,
    required double w,
    required String image,
    required String title,
    required String price,
    required String qty,
    required String status,
    required Color statusColor,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: h * 0.015),
      child: Row(
        children: [
          Image.asset(image, height: h * 0.08, width: w * 0.2, fit: BoxFit.cover),
          SizedBox(width: w * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(price, style: TextStyle(color: Colors.grey)),
                SizedBox(height: h * 0.005),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(status, style: TextStyle(color: statusColor)),
                ),
              ],
            ),
          ),
          Text("Qty: $qty", style: TextStyle(color: Colors.black45,fontWeight: FontWeight.w400,fontSize: 16)),
        ],
      ),
    );
  }
}
