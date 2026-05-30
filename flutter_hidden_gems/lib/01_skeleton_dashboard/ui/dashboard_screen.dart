import 'package:flutter/material.dart';
import 'package:flutter_hidden_gems/01_skeleton_dashboard/models/product.dart';
import 'package:flutter_hidden_gems/01_skeleton_dashboard/repo/inventory_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skeletonizer/skeletonizer.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inventoryState = ref.watch(inventoryProvider);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Inventory Dashboard',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: inventoryState.when(data: (products) {
        return Skeletonizer(
            effect: ShimmerEffect(),
            child: _buildMainContent(products),
            enabled: false);
      }, error: (error, stackTrace) {
        return Center(child: Text("Failed to load inventory:$error"));
      }, loading: () {
        final dummyData = _getDummyData();
        return Skeletonizer(
          enabled: true,
          effect: const PulseEffect(
            from: Colors.grey,
            to: Colors.white,
            duration: Duration(seconds: 1),
          ),
          child: _buildMainContent(dummyData),
        );
      }),
    );
  }

  _buildMainContent(List<Product> products) {
    return Column(
      children: [
        _buildSummaryHeader(),
        Expanded(
          child: _buildProductList(products),
        ),
      ],
    );
  }

  Widget _buildSummaryHeader() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Skeleton.replace(
            replacement: const Bone.circle(size: 60),
            child: const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 35, color: Colors.blueGrey),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Skeleton.keep(
                  child: const Text(
                    'Store Manager',
                    style: TextStyle(
                        color: Colors.blueAccent, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'CDM Branch Hub',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductList(List<Product> products) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        final isOutOfStock = product.stockLevel == 0;

        return Card(
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey[200]!),
          ),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.computer, color: Colors.blueAccent),
            ),
            title: Text(product.name,
                style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(product.category),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Qty: ${product.stockLevel}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: isOutOfStock ? Colors.red : Colors.black,
                  ),
                ),
                if (isOutOfStock)
                  const Text('Restock',
                      style: TextStyle(color: Colors.red, fontSize: 12)),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Product> _getDummyData() {
    return List.generate(
        6,
        (index) => Product(
            id: '000',
            name: 'Loading Product Name...',
            category: BoneMock.country,
            stockLevel: 100));
  }
}
