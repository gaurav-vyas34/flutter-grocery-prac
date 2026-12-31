import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ShopPage()));

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});
  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  final products = {
    'Rice 5kg': 300,
    'Sugar 1kg': 45,
    'Oil 1L': 140,
    'Atta 5kg': 260,
  };
  int count = 0;
  int total = 0;
  bool loading = false;

  void add(int price) {
    setState(() {
      count++;
      total += price;
    });
  }

  Future<void> placeOrder() async {
    setState(() => loading = true);
    await Future.delayed(const Duration(seconds: 5)); // pretend server
    if (!mounted) return;
    final paid = total;
    setState(() {
      loading = false;
      count = 0;
      total = 0;
    });
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Order placed'),
        content: Text('Amount: ₹$paid'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grocery Shop')),
      body: ListView(
        children: [
          for (final p in products.entries)
            ListTile(
              title: Text(p.key),
              subtitle: Text('₹${p.value}'),
              trailing: ElevatedButton(
                onPressed: loading ? null : () => add(p.value),
                child: const Text('Add'),
              ),
            ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Items: $count   Total: ₹$total'),
            const SizedBox(height: 8),
            loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: count == 0 ? null : placeOrder,
                    child: const Text('Place order'),
                  ),
          ],
        ),
      ),
    );
  }
}
