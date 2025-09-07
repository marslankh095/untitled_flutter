import 'package:flutter/material.dart';

class OrderDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        forceMaterialTransparency: true,
        title: Text(
          "Order Details",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(w * 0.04),
        child: ListView(
          children: [
            Text(
              "Order ID: 58967895",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: h * 0.005),
            Text(
              "Order Date: June 25, 2022",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: h * 0.02),
            orderInfo(h, w),
            SizedBox(height: h * 0.02),
            orderStatus(h, w),
            SizedBox(height: h * 0.02),
            cancelOrderButton(h, w),
            SizedBox(height: h * 0.03),
            deliveryAddress(h, w),
            // SizedBox(height: h * 0.02),
            orderSummary(h, w),
          ],
        ),
      ),
    );
  }

  Widget orderInfo(double h, double w) {
    return Container(
      padding: EdgeInsets.all(w * 0.02),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                "assets/images/shoe.jpg",
                height: h * 0.08,
                width: w * 0.2,
                fit: BoxFit.cover,
              ),
              SizedBox(width: w * 0.04),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Mobius OG",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text("\$1200", style: TextStyle(color: Colors.grey)),
                    SizedBox(height: h * 0.005),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        "Placed",
                        style: TextStyle(color: Colors.orange),
                      ),
                    ),
                  ],
                ),
              ),
              Text("Qty: 1", style: TextStyle(color: Colors.black54)),
            ],
          ),
        ],
      ),
    );
  }

  Widget orderStatus(double h, double w) {
    return Container(
      padding: EdgeInsets.all(w * 0.04),
      // decoration: BoxDecoration(
      //   borderRadius: BorderRadius.circular(10),
      //   color: Colors.white,
      //   boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      // ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          statusItem(Icons.shopping_bag, "Placed", Colors.amber, h, w),
          statusItem(Icons.local_shipping, "Shipped", Colors.grey, h, w),
          statusItem(Icons.check_circle, "Delivered", Colors.grey, h, w),
        ],
      ),
    );
  }

  Widget statusItem(
    IconData icon,
    String text,
    Color color,
    double h,
    double w,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: h * 0.04),
        SizedBox(height: h * 0.005),
        Text(
          text,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget cancelOrderButton(double h, double w) {
    return Container(
      width: w * 0.80,
      height: h * 0.06,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey.shade50,
      ),
      child: Center(
        child: Text("Cancel Order", style: TextStyle(color: Colors.black,fontWeight: FontWeight.w500,fontSize: 15)),
      ),
    );
  }

  Widget deliveryAddress(double h, double w) {
    return Container(
      padding: EdgeInsets.all(w * 0.04),
      // decoration: BoxDecoration(
      //   borderRadius: BorderRadius.circular(10),
      //   color: Colors.white,
      //   boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      // ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Delivery Address",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: h * 0.01),
          Text(
            "4517 Washington Ave. Manchester, Kentucky 39495",
            style: TextStyle(
              color: Colors.black45,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: h*0.02,),
          Divider(),
        ],
      ),
    );
  }

  Widget orderSummary(double h, double w) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal:  w * 0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Order Summary",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: h * 0.010),
          summaryRow("Item Total", "\$3150", h, w),
          summaryRow("Discount", "\$20", h, w, color: Colors.green),
          summaryRow("Delivery Charge", "\$0", h, w, color: Colors.green),
          SizedBox(height: h * 0.02),
          Divider(thickness: 1,color: Colors.grey.shade200,),
          SizedBox(height: h * 0.02),
          summaryRow("Grand Total", "\$3130", h, w, isBold: true),
        ],
      ),
    );
  }

  Widget summaryRow(
    String title,
    String value,
    double h,
    double w, {
    bool isBold = false,
    Color? color,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: h * 0.005),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              color: color ?? Colors.black,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              color: color ?? Colors.black,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
