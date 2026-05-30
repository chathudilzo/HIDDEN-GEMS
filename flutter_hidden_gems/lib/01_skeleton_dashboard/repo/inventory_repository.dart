import 'package:flutter_hidden_gems/01_skeleton_dashboard/models/product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class InventoryRepository {
  Future<List<Product>> fetchTechCatalog();
}

class MockInventoryRepository implements InventoryRepository {
  @override
  Future<List<Product>> fetchTechCatalog() async {
    await Future.delayed(const Duration(milliseconds: 6000));

    return const [
      Product(
          id: 'TECH-001',
          name: 'Mechanical Keyboard (Blue Switch)',
          category: 'Peripherals',
          stockLevel: 24),
      Product(
          id: 'TECH-002',
          name: '27" 4K Developer Monitor',
          category: 'Displays',
          stockLevel: 8),
      Product(
          id: 'TECH-003',
          name: 'USB-C 12-in-1 Docking Station',
          category: 'Hubs',
          stockLevel: 45),
      Product(
          id: 'TECH-004',
          name: 'Ergonomic Office Chair',
          category: 'Furniture',
          stockLevel: 12),
      Product(
          id: 'TECH-005',
          name: 'Noise-Cancelling Headphones',
          category: 'Audio',
          stockLevel: 0),
    ];
  }
}

final InventoryRepositoryProvider = Provider<InventoryRepository>((ref) {
  return MockInventoryRepository();
});

final inventoryProvider = FutureProvider<List<Product>>((ref) async {
  final repository = ref.watch(InventoryRepositoryProvider);
  return repository.fetchTechCatalog();
});
