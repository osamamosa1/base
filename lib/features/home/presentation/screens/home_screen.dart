import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:latlong2/latlong.dart';

import '../../../payment/presentation/screens/my_cart_screen.dart';

class MapCartExample extends StatefulWidget {
  @override
  _MapCartExampleState createState() => _MapCartExampleState();
}

class _MapCartExampleState extends State<MapCartExample> {
  final MapController _mapController = MapController();
  Map<int, int> _cart = {}; // itemIndex -> quantity
  List<Marker> _markers = [];

  // Example data
  final List<Map<String, dynamic>> _items = [
    {"name": "head_phone","price": 1200, "lat": 30.0444, "lng": 31.2357, "image": "assets/images/head_phone.jpg"}, // Cairo
    {"name": "head_phone","price": 900, "lat": 29.9753, "lng": 31.1376, "image": "assets/images/head_phone.jpg"},  // Giza
    {"name": "head_phone","price": 1500, "lat": 31.2001, "lng": 29.9187, "image": "assets/images/head_phone.jpg"}, // Alexandria
    {"name": "head_phone","price": 1000, "lat": 30.0444, "lng": 31.2337, "image": "assets/images/head_phone.jpg"}, // Cairo
  ];

  int get total {
    int sum = 0;
    _cart.forEach((index, qty) {
      sum += (_items[index]["price"] as int) * qty;
    });
    return sum;
  }

  void _updateCart(int index, int delta) {
    setState(() {
      final currentQty = _cart[index] ?? 0;
      final newQty = (currentQty + delta).clamp(0, 99);
      if (newQty == 0) {
        _cart.remove(index);
      } else {
        _cart[index] = newQty;
      }

      // update map marker & location
      final item = _items[index];
      final location = LatLng(item["lat"], item["lng"]);
      _markers = [
        Marker(
          width: 80,
          height: 80,
          point: location,
          child: const Icon(Icons.location_on, color: Colors.red, size: 40),
        ),
      ];
      _mapController.move(location, 12);
    });
  }

  Future<void> _saveCart() async {
    final box = await Hive.openBox("cartBox");
    List<Map<String, dynamic>> cartItems = [];
    _cart.forEach((index, qty) {
      final product = _items[index];
      cartItems.add({
        "name": product["name"],
        "price": product["price"],
        "currency": "USD",
        "qty": qty,
      });
    });
    await box.put("cart", cartItems);
    await box.put("total", total);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Cart saved successfully ✅")),
    );
    Navigator.push(context, MaterialPageRoute(builder: (context)=>MyCartScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final double mapHeight = MediaQuery.of(context).size.height * 0.3;

    return Scaffold(
      appBar: AppBar(
        title: Text("Total: \$${total}"),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          // List on top
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                final qty = _cart[index] ?? 0;

                return ListTile(
                  // leading: Image.asset(item["image"], width: 50, height: 50),
                  title: Text("Price: \$${item["price"]}"),
                  subtitle: Text("Lat: ${item["lat"]}, Lng: ${item["lng"]}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle, color: Colors.red),
                        onPressed: () => _updateCart(index, -1),
                      ),
                      Text(qty.toString(), style: const TextStyle(fontSize: 18)),
                      IconButton(
                        icon: const Icon(Icons.add_circle, color: Colors.green),
                        onPressed: () => _updateCart(index, 1),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Map fixed size
          SizedBox(
            height: mapHeight,
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: LatLng(30.0444, 31.2357), // Cairo default
                initialZoom: 6,
              ),
              children: [
                TileLayer(
                  urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: const ['a', 'b', 'c'],
                ),
                MarkerLayer(markers: _markers),
              ],
            ),
          ),

          // Save button at bottom
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.teal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.save, color: Colors.white),
              label: const Text("Save Cart", style: TextStyle(color: Colors.white, fontSize: 18)),
              onPressed: _saveCart,
            ),
          ),
        ],
      ),
    );
  }
}
