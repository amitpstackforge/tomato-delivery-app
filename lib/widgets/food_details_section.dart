import '../models/menu_item.dart';
import '../models/food_nav_item.dart';
import 'package:flutter/material.dart';


class FoodDetailsSection extends StatelessWidget {
  const FoodDetailsSection({
    super.key,
    required this.selectedFood,
  });

  final FoodNavItem selectedFood;

  @override
  Widget build(BuildContext context) {
    if (selectedFood.label == 'Biryani') {
      return const BiryaniPagedDetails();
    }

    if (selectedFood.label != 'Butter Chicken') {
      return const SizedBox.expand();
    }

    const butterChickenItems = [
      MenuItem(
        name: 'Butter Chicken',
        price: 140,
        imageUrl:
            'https://foodish-api.com/images/butter-chicken/butter-chicken4.jpg',
      ),
      MenuItem(
        name: 'Butter Chicken with Naan',
        price: 160,
        imageUrl:
            'https://foodish-api.com/images/butter-chicken/butter-chicken8.jpg',
      ),
      MenuItem(
        name: 'Butter Chicken with Rice',
        price: 150,
        imageUrl:
            'https://foodish-api.com/images/butter-chicken/butter-chicken12.jpg',
      ),
    ];

    return const FoodMenuDetails(
      title: 'Butter Chicken',
      items: butterChickenItems,
    );
  }
}

class BiryaniPagedDetails extends StatelessWidget {
  const BiryaniPagedDetails({super.key});

  static const _items = [
    _BiryaniDeal(
      name: 'Chicken Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani75.jpg',
      offerText: '40/- OFF above 99',
      rating: 4.0,
    ),
    _BiryaniDeal(
      name: 'Mutton Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani80.jpg',
      offerText: '50/- OFF above 129',
      rating: 4.2,
    ),
    _BiryaniDeal(
      name: 'Aloo Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani84.jpg',
      offerText: '30/- OFF above 79',
      rating: 3.9,
    ),
    _BiryaniDeal(
      name: 'Hyderabadi Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani92.jpg',
      offerText: '60/- OFF above 149',
      rating: 4.4,
    ),
    _BiryaniDeal(
      name: 'Egg Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani87.jpg',
      offerText: '35/- OFF above 89',
      rating: 4.1,
    ),
    _BiryaniDeal(
      name: 'Paneer Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani90.jpg',
      offerText: '45/- OFF above 119',
      rating: 4.0,
    ),
    _BiryaniDeal(
      name: 'Dum Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani95.jpg',
      offerText: '55/- OFF above 139',
      rating: 4.3,
    ),
    _BiryaniDeal(
      name: 'Kolkata Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani98.jpg',
      offerText: '40/- OFF above 109',
      rating: 4.2,
    ),
    _BiryaniDeal(
      name: 'Lucknowi Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani101.jpg',
      offerText: '65/- OFF above 159',
      rating: 4.5,
    ),
    _BiryaniDeal(
      name: 'Andhra Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani104.jpg',
      offerText: '50/- OFF above 129',
      rating: 4.1,
    ),
    _BiryaniDeal(
      name: 'Chettinad Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani107.jpg',
      offerText: '45/- OFF above 119',
      rating: 4.0,
    ),
    _BiryaniDeal(
      name: 'Bohri Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani110.jpg',
      offerText: '60/- OFF above 149',
      rating: 4.2,
    ),
    _BiryaniDeal(
      name: 'Sindhi Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani113.jpg',
      offerText: '55/- OFF above 139',
      rating: 4.1,
    ),
    _BiryaniDeal(
      name: 'Thalassery Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani116.jpg',
      offerText: '70/- OFF above 169',
      rating: 4.6,
    ),
    _BiryaniDeal(
      name: 'Beef Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani119.jpg',
      offerText: '65/- OFF above 159',
      rating: 4.3,
    ),
    _BiryaniDeal(
      name: 'Fish Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani122.jpg',
      offerText: '50/- OFF above 129',
      rating: 4.0,
    ),
    _BiryaniDeal(
      name: 'Keema Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani125.jpg',
      offerText: '60/- OFF above 149',
      rating: 4.2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // 3 pages, 6 items each.
    const pageCount = 3;
    const perPage = 6;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 8, 6, 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Biryani',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF2C2C2C),
                  ),
            ),
          ),
        ),
        Expanded(
          child: PageView.builder(
            itemCount: pageCount,
            itemBuilder: (context, pageIndex) {
              final start = pageIndex * perPage;
              final end = start + perPage;
              final pageItems = _items.sublist(start, end);
              return Padding(
                padding: const EdgeInsets.fromLTRB(6, 0, 6, 20),
                child: _BiryaniPage(items: pageItems),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _BiryaniPage extends StatelessWidget {
  const _BiryaniPage({required this.items});

  final List<_BiryaniDeal> items;

  @override
  Widget build(BuildContext context) {
    // Exactly 6 items: 3 top, 3 bottom.
    return Column(
      children: [
        Expanded(
          child: Row(
            children: [
              Expanded(child: _BiryaniTile(item: items[0])),
              const SizedBox(width: 4),
              Expanded(child: _BiryaniTile(item: items[1])),
              const SizedBox(width: 4),
              Expanded(child: _BiryaniTile(item: items[2])),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: Row(
            children: [
              Expanded(child: _BiryaniTile(item: items[3])),
              const SizedBox(width: 4),
              Expanded(child: _BiryaniTile(item: items[4])),
              const SizedBox(width: 4),
              Expanded(child: _BiryaniTile(item: items[5])),
            ],
          ),
        ),
      ],
    );
  }
}

class _BiryaniDeal {
  const _BiryaniDeal({
    required this.name,
    required this.imageUrl,
    required this.offerText,
    required this.rating,
  });

  final String name;
  final String imageUrl;
  final String offerText;
  final double rating;
}

class _BiryaniTile extends StatelessWidget {
  const _BiryaniTile({required this.item});

  final _BiryaniDeal item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 16,
            offset: Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.network(
                    item.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: const Color(0xFFF7F7F7),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.restaurant_menu,
                        color: Color(0xFFE14B3B),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 8,
                  top: 8,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.88),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      item.offerText,
                      style: textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 8,
                  bottom: 8,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.66),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '★ ${item.rating.toStringAsFixed(1)}',
                      style: textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF2C2C2C),
                  ),
                ),
                const SizedBox(height: 6),
                const _RotatingMetaLine(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RotatingMetaLine extends StatefulWidget {
  const _RotatingMetaLine();

  @override
  State<_RotatingMetaLine> createState() => _RotatingMetaLineState();
}

class _RotatingMetaLineState extends State<_RotatingMetaLine> {
  int _index = 0;
  static const _values = ['Near & Fast', '25–30 mins'];

  @override
  void initState() {
    super.initState();
    _tick();
  }

  void _tick() async {
    while (mounted) {
      await Future<void>.delayed(const Duration(milliseconds: 1400));
      if (!mounted) return;
      setState(() => _index = (_index + 1) % _values.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final value = _values[_index];

    final color = value == 'Near & Fast'
        ? const Color(0xFF2E7D32)
        : const Color(0xFF2C2C2C);

    return SizedBox(
      height: 18,
      child: ClipRect(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 280),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) {
            final offsetAnimation = Tween<Offset>(
              begin: const Offset(0, 0.85),
              end: Offset.zero,
            ).animate(animation);
            return SlideTransition(position: offsetAnimation, child: child);
          },
          child: Text(
            value,
            key: ValueKey(value),
            style: textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}

class FoodMenuDetails extends StatelessWidget {
  const FoodMenuDetails({
    super.key,
    required this.title,
    required this.items,
  });

  final String title;
  final List<MenuItem> items;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          sliver: SliverToBoxAdapter(
            child: Text(
              title,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: const Color(0xFF2C2C2C),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          sliver: SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.78,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) => _MenuItemTile(item: items[index]),
          ),
        ),
      ],
    );
  }
}

class _MenuItemTile extends StatelessWidget {
  const _MenuItemTile({required this.item});

  final MenuItem item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 1.25,
            child: Image.network(
              item.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: const Color(0xFFF7F7F7),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.restaurant_menu,
                  color: Color(0xFFE14B3B),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF2C2C2C),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '₹ ${item.price}',
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFFE14B3B),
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
