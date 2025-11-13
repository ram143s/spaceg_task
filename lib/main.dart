import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: CouponsPage()),
  );
}

class CouponsPage extends StatelessWidget {
  const CouponsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actionsPadding: EdgeInsets.all(12),
        elevation: 0,
        backgroundColor: Colors.white38,

        actions: [
          Image.asset(
            'assets/image.png',
            width: 150,
            height: 50,
            fit: BoxFit.fill,
            // height: 24,
          ),
          Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.menu,
              color: Color.fromARGB(221, 211, 106, 106),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: const [
                Icon(Icons.arrow_back, color: Colors.brown),
                Text(
                  " Coupons",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                CouponCard(
                  price: "₹6,900",
                  title: "LONGSTAY",
                  description:
                      "15% off when you book for 5 days or more and 20% off when you book for 30 days or more.",
                ),
                const SizedBox(height: 12),
                CouponCard(
                  price: "₹6,900",
                  title: "LONGSTAY",
                  description:
                      "15% off when you book for 5 days or more and 20% off when you book for 30 days or more.",
                ),
                const SizedBox(height: 24),
                const Text(
                  "Payment offers:",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                CouponCard(
                  price: "₹6,900",
                  title: "LONGSTAY",
                  description:
                      "15% off when you book for 5 days or more and 20% off when you book for 30 days or more.",
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
          const BottomReserveBar(),
        ],
      ),
    );
  }
}

class CouponCard extends StatelessWidget {
  final String price;
  final String title;
  final String description;

  const CouponCard({
    super.key,
    required this.price,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 240, 234, 234),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 150,
            decoration: const BoxDecoration(
              color: Color(0xFFD2691E),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
            ),
            alignment: Alignment.center,
            child: RotatedBox(
              quarterTurns: -1,
              child: Text(
                price,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.local_offer_outlined,
                          size: 18,
                          color: Colors.brown,
                        ),
                        label: const Text(
                          "Apply",
                          style: TextStyle(
                            color: Colors.brown,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 13,
                      height: 1.3,
                    ),
                  ),
                  Divider(thickness: 0.5),

                  const Text(
                    "Read more",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BottomReserveBar extends StatelessWidget {
  const BottomReserveBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            color: Colors.green[700],
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.card_giftcard, color: Colors.white, size: 18),
                SizedBox(width: 8),
                Text(
                  "Book now & Unlock exclusive rewards!",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Row(
                      children: [
                        Text(
                          "₹19,500",
                          style: TextStyle(
                            color: Color.fromARGB(255, 224, 62, 3),
                            fontSize: 14,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        SizedBox(width: 6),
                        Text(
                          "₹16,000",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(" for 2 nights", style: TextStyle(fontSize: 13)),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          "24 Apr - 26 Apr | 8 guests",
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        IconButton(
                          onPressed: null,
                          icon: Icon(
                            Icons.edit_calendar,
                            color: Color.fromARGB(255, 46, 4, 4),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 234, 64, 3),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Reserve",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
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
