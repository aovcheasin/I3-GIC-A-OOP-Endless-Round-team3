import 'package:flutter/material.dart';

class Handinfo extends StatefulWidget{
  final double width;
  final double height;

  const Handinfo({
    super.key,
    this.width = 160,
    this.height = 50,
  });

  @override
  State<StatefulWidget> createState() {
    return _HandinfoState();
  }
}

class _HandinfoState extends State<Handinfo> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
  child: ElevatedButton(
    onPressed: () {
      _showHandInfoDialog(context);
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFD84A3A), 
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      elevation: 2,
    ),
    child: const Text(
      "Run Info",
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontFamily: 'balatro',
        fontSize: 32,
      ),
    ),
  ),
);

  }

  void _showHandInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            width: 800,
            height: 650,
            decoration: BoxDecoration(
              color: const Color(0xFF1E2528),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey, width: 2),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text(
                  "Poker Hands",
                  style: TextStyle(
                    fontFamily: 'balatro',
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 70, 128, 198).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ListView(
                      children: [
                        _buildHandRow("Straight Flush", 100, 8),
                        _buildHandRow("Four of a Kind", 60, 7),
                        _buildHandRow("Full House", 40, 4),
                        _buildHandRow("Flush", 35, 4),
                        _buildHandRow("Straight", 30, 4),
                        _buildHandRow("Three of a Kind", 30, 3),
                        _buildHandRow("Two Pair", 20, 2),
                        _buildHandRow("Pair", 10, 2),
                        _buildHandRow("High Card", 5, 1),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text("Close", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHandRow(String name, int chips, int mult) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 20, fontFamily: 'balatro')),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 4),
                decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(4)),
                child: Text("$chips", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 7),
                child: Text("X", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 4),
                decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(4)),
                child: Text("$mult", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          )
        ],
      ),
    );
  }
}