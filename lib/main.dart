import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Digunakan untuk format mata uang[cite: 3]

void main() {
  runApp(MyApp());
}

//-------------------- ROOT APP --------------------
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Toko Tani Makmur',
      theme: ThemeData(primarySwatch: Colors.green),
      home: HomePage(),
    ); // MaterialApp[cite: 3]
  }
}

//-------------------- HOME PAGE --------------------
class HomePage extends StatefulWidget {
  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  // Format mata uang Rupiah[cite: 3]
  final formatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );

  final List<Map<String, dynamic>> produk = [
    {"nama": "Jagung", "harga": 5000, "icon": "🌽"},
    {"nama": "Padi", "harga": 10000, "icon": "🌾"},
    {"nama": "Wortel", "harga": 7000, "icon": "🥕"},
  ];

  List<Map<String, dynamic>> keranjang = [];

  // Fungsi untuk menambah item ke keranjang atau menambah quantity[cite: 3]
  void tambahKeKeranjang(Map<String, dynamic> item) {
    int index = keranjang.indexWhere((e) => e['nama'] == item['nama']);
    setState(() {
      if (index >= 0) {
        keranjang[index]['qty']++;
      } else {
        keranjang.add({...item, "qty": 1});
      }
    });
  }

  // Fungsi untuk menghitung total item untuk badge[cite: 3]
  int totalItem() {
    int total = 0;
    for (var item in keranjang) {
      total += item['qty'] as int;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Toko Tani Makmur"),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          CartPage(keranjang: keranjang, formatter: formatter),
                    ),
                  ).then((value) {
                    setState(() {}); // Refresh state saat kembali dari halaman keranjang[cite: 3]
                  });
                },
              ), // IconButton
              if (totalItem() > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.red,
                    child: Text(
                      totalItem().toString(),
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ), // Text
                  ), // CircleAvatar
                ), // Positioned[cite: 3]
            ],
          ), // Stack
        ],
      ), // AppBar
      body: ListView.builder(
        itemCount: produk.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Text(
                produk[index]['icon'],
                style: TextStyle(fontSize: 28),
              ),
              title: Text(
                produk[index]['nama'],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(formatter.format(produk[index]['harga'])),
              trailing: ElevatedButton(
                child: Text("Tambah"),
                onPressed: () => tambahKeKeranjang(produk[index]),
              ), // ElevatedButton[cite: 3]
            ), // ListTile
          ); // Card
        },
      ), // ListView.builder
    ); // Scaffold
  }
}

//-------------------- CART PAGE --------------------
class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> keranjang;
  final NumberFormat formatter;

  CartPage({required this.keranjang, required this.formatter});

  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Menghitung total harga seluruh isi keranjang[cite: 3]
  int totalHarga() {
    int total = 0;
    for (var item in widget.keranjang) {
      total += (item['harga'] * item['qty']) as int;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Keranjang")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget.keranjang.length,
              itemBuilder: (context, index) {
                var item = widget.keranjang[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(item['nama']),
                    subtitle: Text(widget.formatter.format(item['harga'])),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Tombol Kurang[cite: 3]
                        IconButton(
                          icon: Icon(Icons.remove),
                          onPressed: () {
                            setState(() {
                              if (item['qty'] > 1) {
                                item['qty']--;
                              }
                            });
                          },
                        ),
                        Text(item['qty'].toString()),
                        // Tombol Tambah[cite: 3]
                        IconButton(
                          icon: Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              item['qty']++;
                            });
                          },
                        ),
                        // Tombol Hapus[cite: 3]
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              widget.keranjang.removeAt(index);
                            });
                          },
                        ),
                      ],
                    ), // Row
                  ), // ListTile
                ); // Card
              },
            ), // ListView.builder
          ), // Expanded
          Divider(),
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Total: ${widget.formatter.format(totalHarga())}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ), // Text
          ), // Padding
        ],
      ), // Column
    ); // Scaffold[cite: 3]
  }
}