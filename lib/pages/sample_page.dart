import 'package:flutter/material.dart';
import '../widgets/top_button.dart';
import '../widgets/info_card.dart';
import '../widgets/fancy_grid.dart';

class SamplePage extends StatelessWidget {
  const SamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // SECTION A B C
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.lightBlue.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    TopButton(text: "A", color: Colors.redAccent),
                    TopButton(text: "B", color: Colors.orange),
                    TopButton(text: "C", color: Color(0xFFFFD54F)),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Fancy Section
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.lightBlue.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const FancyGrid(),
              ),

              const SizedBox(height: 20),

              // Info Cards
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.lightBlue.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: const [
                    Text(
                      "Info Cards",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InfoCard(value: "23", label: "Active", color: Colors.teal),
                        InfoCard(value: "15", label: "Pending", color: Colors.orange),
                        InfoCard(value: "7", label: "Completed", color: Colors.green),
                      ],
                    )
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
