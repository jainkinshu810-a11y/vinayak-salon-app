import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

const String salonWhatsAppNumber = '91XXXXXXXXXX';
const String googleReviewUrl =
    'https://google.com';

const Color kEspresso = Color(0xFF23140E);
const Color kRoast = Color(0xFF47291B);
const Color kGold = Color(0xFFC99B63);
const Color kGoldSoft = Color.fromRGBO(201, 155, 99, 0.25);
const Color kGoldBorder = Color.fromRGBO(201, 155, 99, 0.55);
const Color kCream = Color(0xFFFAF5EE);
const Color kCard = Colors.white;
const Color kMuted = Color(0xFF6E5D53);

void main() {
  runApp(const VinayakSalonApp());
}

class SalonService {
  final String id;
  final String name;
  final String category;
  final String subtitle;
  final String duration;
  final int? price;
  final String priceLabel;
  final String imageUrl;
  final IconData icon;
  final bool featured;

  const SalonService({
    required this.id,
    required this.name,
    required this.category,
    required this.subtitle,
    required this.duration,
    this.price,
    required this.priceLabel,
    required this.imageUrl,
    required this.icon,
    this.featured = false,
  });
}

class BookingRecord {
  final String id;
  final String customerName;
  final String customerPhone;
  final String specialist;
  final String dateText;
  final String slot;
  final List<String> serviceNames;
  final int payableTotal;
  final bool hasEnquiry;
  String status;

  BookingRecord({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.specialist,
    required this.dateText,
    required this.slot,
    required this.serviceNames,
    required this.payableTotal,
    required this.hasEnquiry,
    this.status = 'Pending WhatsApp',
  });
}

const String kHeroBannerUrl =
    'https://unsplash.com';

const List<SalonService> kServices = [
  SalonService(
    id: 'mens_cut',
    name: "Men's Haircut",
    category: 'Hair',
    subtitle: 'Precision cut, blow-dry styling & everyday grooming',
    duration: '30 min',
    price: 99,
    priceLabel: '₹99',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.content_cut,
    featured: true,
  ),
  SalonService(
    id: 'mens_combo',
    name: "Men's Combo",
    category: 'Hair',
    subtitle: 'Hair Wash + Beard Trim + Haircut value combo',
    duration: '50 min',
    price: 199,
    priceLabel: '₹199',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.face_retouching_natural,
    featured: true,
  ),
  SalonService(
    id: 'ladies_combo',
    name: 'Ladies Combo Offer',
    category: 'Skin',
    subtitle: 'Hair + Threading + De-tan · Special Combo Offer',
    duration: '60 min',
    price: 399,
    priceLabel: '₹399*',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.spa,
    featured: true,
  ),
  SalonService(
    id: 'ladies_cut',
    name: 'Ladies Haircut',
    category: 'Hair',
    subtitle: 'U-cut, V-cut, step cut, layer cut, feather cut & more',
    duration: '45 min',
    priceLabel: 'Enquire',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.content_cut,
  ),
  SalonService(
    id: 'child_cut',
    name: 'Child Haircut',
    category: 'Hair',
    subtitle: 'Gentle, neat haircut styles for boys and girls',
    duration: '25 min',
    priceLabel: 'Enquire',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.child_care,
  ),
  SalonService(
    id: 'massage',
    name: 'Body Massage',
    category: 'Spa',
    subtitle: 'Relaxation & stress-relief full body massage',
    duration: '60 min',
    priceLabel: 'Enquire',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.hot_tub,
  ),
  SalonService(
    id: 'beauty_care',
    name: 'Beauty & Care',
    category: 'Skin',
    subtitle: 'Facials, skin care, makeup & festive beauty packages',
    duration: '60 min',
    price: 399,
    priceLabel: '₹399*',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.auto_awesome,
  ),
  SalonService(
    id: 'nail_art',
    name: 'Nail Art',
    category: 'Skin',
    subtitle: 'Clean manicure, gel polish & creative nail designs',
    duration: '40 min',
    priceLabel: 'Enquire',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.brush,
  ),
  SalonService(
    id: 'hair_spa',
    name: 'Hair Spa & Wash',
    category: 'Spa',
    subtitle: 'Deep conditioning wash, nourishing spa & scalp care',
    duration: '45 min',
    priceLabel: 'Starting',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.water_drop,
  ),
  SalonService(
    id: 'mehndi',
    name: 'Mehndi',
    category: 'Special',
    subtitle: 'Minimalist & festive mehndi designs for occasions',
    duration: '45 min',
    priceLabel: 'Enquire',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.local_florist,
  ),
  SalonService(
    id: 'hair_wig',
    name: 'Hair Wig',
    category: 'Special',
    subtitle: 'Natural wig styles, hairpiece fitting & consultation',
    duration: '30 min',
    priceLabel: 'Enquire',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.style,
  ),
  SalonService(
    id: 'academy',
    name: 'Academy',
    category: 'Special',
    subtitle: 'Hands-on salon training, batches & admission enquiry',
    duration: 'Course info',
    priceLabel: 'Enquire',
    imageUrl:
        'https://unsplash.com',
    icon: Icons.school,
  ),
];

const List<String> kCategories = ['All', 'Hair', 'Skin', 'Spa', 'Special'];
const List<String> kSpecialists = [
  'Any Expert',
  'Gents Stylist',
  'Ladies Stylist',
];
const Map<String, List<String>> kSlotGroups = {
  'Morning': ['7:30 AM', '9:00 AM', '10:30 AM'],
  'Afternoon': ['12:00 PM', '2:00 PM', '4:00 PM'],
  'Evening': ['6:00 PM', '8:00 PM', '9:30 PM'],
};

class VinayakSalonApp extends StatelessWidget {
  const VinayakSalonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vinayak Parlour & Salon',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kEspresso,
          primary: kEspresso,
          secondary: kGold,
          surface: kCream,
        ),
        scaffoldBackgroundColor: kCream,
      ),
      builder: (context, child) {
        if (!kIsWeb || child == null) {
          return child ?? const SizedBox.shrink();
        }
        return Container(
          color: const Color(0xFF140D0A),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: kGoldBorder, width: 3),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black54,
                  blurRadius: 28,
                  offset: Offset(0, 12),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(29),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 390, maxHeight: 820),
                child: child,
              ),
            ),
          ),
        );
      },
      home: const SalonShell(),
    );
  }
}

class NetworkPhoto extends StatelessWidget {
  final String url;
  final IconData fallbackIcon;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;

  const NetworkPhoto({
    super.key,
    required this.url,
    required this.fallbackIcon,
    this.width,
    this.height,
    this.borderRadius = BorderRadius.zero,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            width: width,
            height: height,
            color: const Color.fromRGBO(35, 20, 14, 0.08),
            child: const Center(
              child: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [kEspresso, kRoast],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Icon(fallbackIcon, color: kGold, size: 28),
          ),
        ),
      ),
    );
  }
}

class SalonShell extends StatefulWidget {
  const SalonShell({super.key});

  @override
  State<SalonShell> createState() => _SalonShellState();
}

class _SalonShellState extends State<SalonShell> {
  int _tabIndex = 0;
  String _selectedCategory = 'All';
  String _searchQuery = '';
  String _specialist = kSpecialists.first;
  String _selectedSlot = '10:30 AM';
  DateTime _selectedDate = DateTime.now();
  bool _couponApplied = false;

  final Set<String> _bagIds = {'mens_combo'};
  final List<BookingRecord> _bookings = [];
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _phoneCtrl = TextEditingController();
  final TextEditingController _couponCtrl = TextEditingController();

  List<SalonService> get _bagServices =>
      kServices.where((s) => _bagIds.contains(s.id)).toList();

  int get _subtotal =>
      _bagServices.fold(0, (sum, s) => sum + (s.price ?? 0));

  int get _discount => (_couponApplied && _subtotal >= 199) ? 50 : 0;

  int get _finalTotal => (_subtotal - _discount).clamp(0, 999999);

  bool get _hasEnquiry => _bagServices.any((s) => s.price == null);

  List<SalonService> get _filteredServices {
    final q = _searchQuery.trim().toLowerCase();
    return kServices.where((s) {
      final catOk =
          _selectedCategory == 'All' || s.category == _selectedCategory;
      final qOk = q.isEmpty ||
          s.name.toLowerCase().contains(q) ||
          s.subtitle.toLowerCase().contains(q);
      return catOk && qOk;
    }).toList();
  }

  void _toggleItem(String id) {
    setState(() {
      if (_bagIds.contains(id)) {
        _bagIds.remove(id);
      } else {
        _bagIds.add(id);
      }
      if (_subtotal < 199) _couponApplied = false;
    });
  }

  void _applyCoupon() {
    final code = _couponCtrl.text.trim().toUpperCase();
    if (code == 'WELCOME50' && _subtotal >= 199) {
      setState(() => _couponApplied = true);
      _toast('Coupon WELCOME50 applied: ₹50 off');
    } else if (_subtotal < 199) {
      _toast('Add services worth ₹199+ to use WELCOME50');
    } else {
      _toast('Try code WELCOME50 for ₹50 off');
    }
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void _confirmBooking() {
    final name = _nameCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    if (_bagServices.isEmpty) {
      _toast('Select at least 1 service first.');
      return;
    }
    if (name.isEmpty) {
      _toast('Please enter your name.');
      return;
    }

    final dateText =
        '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}';
    final serviceNames = _bagServices.map((s) => s.name).toList();
    final record = BookingRecord(
      id: 'VP${100 + _bookings.length + 1}',
      customerName: name,
      customerPhone: phone.isEmpty ? 'Not shared' : phone,
      specialist: _specialist,
      dateText: dateText,
      slot: _selectedSlot,
      serviceNames: serviceNames,
      payableTotal: _finalTotal,
      hasEnquiry: _hasEnquiry,
    );

    final lines = _bagServices
        .map((s) => '- ${s.name} (${s.priceLabel})')
        .join('\n');
    final waText = '''
Hello Vinayak Parlour & Salon, Barmer!
Booking Ref: ${record.id}
Name: ${record.customerName}
Phone: ${record.customerPhone}
Specialist: ${record.specialist}
Date: ${record.dateText} | Slot: ${record.slot}
Services:
$lines
${_discount > 0 ? 'Promo WELCOME50: -₹$_discount\n' : ''}Estimated Total: ₹${record.payableTotal}${record.hasEnquiry ? ' + enquiry items' : ''}
''';

    setState(() {
      _bookings.insert(0, record);
    });

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: kCard,
        title: Text(
          'Booking ${record.id} Saved',
          style: const TextStyle(fontWeight: FontWeight.bold, color: kEspresso),
        ),
        content: SingleChildScrollView(child: SelectableText(waText)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              setState(() => _tabIndex = 2);
            },
            child: const Text('View in Bookings'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _couponCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _homeTab(),
      _servicesTab(),
      _bookingsTab(),
      _visitTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kCream,
        surfaceTintColor: Colors.transparent,
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: kEspresso,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text(
                  'V',
                  style: TextStyle(
                    color: kGold,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Vinayak Parlour & Salon',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: kEspresso,
                    ),
                  ),
                  Text(
                    'Kothwali, Barmer • 7 AM – 11 PM',
                    style: TextStyle(fontSize: 11, color: kMuted),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Open Checkout',
            onPressed: _openBookingSheet,
            icon: Badge(
              label: Text('${_bagIds.length}'),
              isLabelVisible: _bagIds.isNotEmpty,
              child: const Icon(Icons.shopping_bag_outlined, color: kEspresso),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: screens[_tabIndex]),
          if (_bagServices.isNotEmpty) _floatingBagBar(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: kGoldSoft,
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.content_cut_outlined),
            selectedIcon: Icon(Icons.content_cut),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Badge(
              label: Text('${_bookings.length}'),
              isLabelVisible: _bookings.isNotEmpty,
              child: const Icon(Icons.receipt_long_outlined),
            ),
            selectedIcon: const Icon(Icons.receipt_long),
            label: 'Bookings',
          ),
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Visit',
          ),
        ],
      ),
    );
  }

  Widget _floatingBagBar() {
    final summary =
        _hasEnquiry ? '₹$_finalTotal + enquiry' : '₹$_finalTotal est.';
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 4, 12, 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: kEspresso,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_bagServices.length} item(s) in bag',
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
                Text(
                  summary,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: kGold,
              foregroundColor: kEspresso,
              padding: const EdgeInsets.symmetric(horizontal: 14),
            ),
            onPressed: _openBookingSheet,
            child: const Text(
              'Select Slot',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _homeTab() {
    final featured = kServices.where((s) => s.featured).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            height: 205,
            child: Stack(
              fit: StackFit.expand,
              children: [
                const NetworkPhoto(
                  url: kHeroBannerUrl,
                  fallbackIcon: Icons.content_cut,
                ),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color.fromRGBO(35, 20, 14, 0.92),
                        Color.fromRGBO(35, 20, 14, 0.35),
                      ],
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: kGold,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'GENTS & LADIES  •  4.1 ★',
                          style: TextStyle(
                            color: kEspresso,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Feel beautiful.\nBe yourself.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          height: 1.15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: kEspresso,
                          minimumSize: const Size(0, 36),
                        ),
                        onPressed: _openBookingSheet,
                        icon: const Icon(Icons.calendar_today, size: 15),
                        label: const Text('Book Appointment'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: kGoldSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: kGoldBorder),
          ),
          child: const Row(
            children: [
              Icon(Icons.local_offer, color: kEspresso, size: 20),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Use code WELCOME50 at checkout for ₹50 off on ₹199+ bookings',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: kEspresso,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Categories',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: kEspresso,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _categoryPill('Hair', Icons.content_cut),
            const SizedBox(width: 8),
            _categoryPill('Skin', Icons.auto_awesome),
            const SizedBox(width: 8),
            _categoryPill('Spa', Icons.spa),
            const SizedBox(width: 8),
            _categoryPill('Special', Icons.local_florist),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Popular Combos',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: kEspresso,
              ),
            ),
            TextButton(
              onPressed: () => setState(() {
                _selectedCategory = 'All';
                _tabIndex = 1;
              }),
              child: const Text('All 12'),
            ),
          ],
        ),
        SizedBox(
          height: 222,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: featured.length,
            separatorBuilder: (context, index) => const SizedBox(width: 10),
            itemBuilder: (context, i) => _featuredCard(featured[i]),
          ),
        ),
      ],
    );
  }

  Widget _categoryPill(String cat, IconData icon) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => setState(() {
          _selectedCategory = cat;
          _tabIndex = 1;
        }),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.black12),
          ),
          child: Column(
            children: [
              Icon(icon, color: kEspresso, size: 20),
              const SizedBox(height: 5),
              Text(
                cat,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: kEspresso,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _featuredCard(SalonService s) {
    final added = _bagIds.contains(s.id);
    return Container(
      width: 175,
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NetworkPhoto(
            url: s.imageUrl,
            fallbackIcon: s.icon,
            width: 175,
            height: 106,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: kEspresso,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  s.duration,
                  style: const TextStyle(fontSize: 11, color: kMuted),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      s.priceLabel,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: kEspresso,
                      ),
                    ),
                    InkWell(
                      onTap: () => _toggleItem(s.id),
                      borderRadius: BorderRadius.circular(9),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: added ? kEspresso : kGoldSoft,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Text(
                          added ? 'Added' : '+ Add',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: added ? Colors.white : kEspresso,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _servicesTab() {
    final list = _filteredServices;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
          child: TextField(
            onChanged: (v) => setState(() => _searchQuery = v),
            decoration: InputDecoration(
              hintText: 'Search haircut, combo, facial, mehndi...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: kCard,
              contentPadding: EdgeInsets.zero,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: kCategories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final cat = kCategories[i];
              final selected = cat == _selectedCategory;
              return ChoiceChip(
                label: Text(cat),
                selected: selected,
                selectedColor: kEspresso,
                labelStyle: TextStyle(
                  fontSize: 12,
                  color: selected ? Colors.white : kEspresso,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _selectedCategory = cat),
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
            itemCount: list.length,
            itemBuilder: (context, i) {
              final s = list[i];
              final added = _bagIds.contains(s.id);
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: kCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: added ? kGold : Colors.black12,
                    width: added ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    NetworkPhoto(
                      url: s.imageUrl,
                      fallbackIcon: s.icon,
                      width: 78,
                      height: 78,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: kEspresso,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            s.subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 11, color: kMuted),
                          ),
                          const SizedBox(height: 7),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${s.priceLabel} • ${s.duration}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  color: kEspresso,
                                ),
                              ),
                              FilledButton.tonal(
                                style: FilledButton.styleFrom(
                                  backgroundColor: added ? kEspresso : kGoldSoft,
                                  foregroundColor:
                                      added ? Colors.white : kEspresso,
                                  minimumSize: const Size(0, 30),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 11,
                                  ),
                                ),
                                onPressed: () => _toggleItem(s.id),
                                child: Text(
                                  added ? 'Added' : '+ Add',
                                  style: const TextStyle(fontSize: 11),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _openBookingSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: kCream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final dateLabel =
              '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}';
          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.88,
            maxChildSize: 0.95,
            builder: (context, scrollCtrl) => ListView(
              controller: scrollCtrl,
              padding: const EdgeInsets.all(16),
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Book Your Slot',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kEspresso,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: _bagServices
                      .map(
                        (s) => InputChip(
                          label: Text('${s.name} (${s.priceLabel})'),
                          onDeleted: () {
                            _toggleItem(s.id);
                            setSheetState(() {});
                          },
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Specialist Preference',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: kSpecialists
                      .map(
                        (sp) => ChoiceChip(
                          label: Text(sp, style: const TextStyle(fontSize: 12)),
                          selected: _specialist == sp,
                          onSelected: (_) {
                            setState(() => _specialist = sp);
                            setSheetState(() {});
                          },
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  icon: const Icon(Icons.date_range),
                  label: Text('Visit Date: $dateLabel'),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: ctx,
                      initialDate: _selectedDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 60)),
                    );
                    if (picked != null) {
                      setState(() => _selectedDate = picked);
                      setSheetState(() {});
                    }
                  },
                ),
                const SizedBox(height: 12),
                for (final entry in kSlotGroups.entries) ...[
                  Text(
                    entry.key,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: kMuted,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: entry.value
                        .map(
                          (slot) => ChoiceChip(
                            label: Text(
                              slot,
                              style: const TextStyle(fontSize: 12),
                            ),
                            selected: _selectedSlot == slot,
                            selectedColor: kEspresso,
                            labelStyle: TextStyle(
                              color: _selectedSlot == slot
                                  ? Colors.white
                                  : kEspresso,
                            ),
                            onSelected: (_) {
                              setState(() => _selectedSlot = slot);
                              setSheetState(() {});
                            },
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 8),
                ],
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _couponCtrl,
                        decoration: InputDecoration(
                          hintText: 'Promo code (WELCOME50)',
                          filled: true,
                          fillColor: kCard,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.tonal(
                      onPressed: () {
                        _applyCoupon();
                        setSheetState(() {});
                      },
                      child: const Text('Apply'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _nameCtrl,
                  decoration: InputDecoration(
                    labelText: 'Your Name',
                    filled: true,
                    fillColor: kCard,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _phoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Mobile Number (optional)',
                    filled: true,
                    fillColor: kCard,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Payable Estimate: ₹$_finalTotal${_discount > 0 ? ' (₹50 saved)' : ''}${_hasEnquiry ? ' + enquiry' : ''}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: kEspresso,
                  ),
                ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: kEspresso,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: const Icon(Icons.chat),
                  label: const Text('Confirm & Send on WhatsApp'),
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _confirmBooking();
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _bookingsTab() {
    if (_bookings.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.calendar_month, size: 48, color: kGold),
              const SizedBox(height: 10),
              const Text(
                'No bookings yet',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: kEspresso,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Add services and tap Select Slot to create your first appointment.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: kMuted),
              ),
              const SizedBox(height: 14),
              FilledButton(
                onPressed: _openBookingSheet,
                child: const Text('Book Now'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: _bookings.length,
      itemBuilder: (context, i) {
        final b = _bookings[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Ref #${b.id} • ${b.dateText}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: kEspresso,
                    ),
                  ),
                  Text(
                    b.status,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: b.status == 'Cancelled' ? Colors.red : kRoast,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${b.slot} • ${b.specialist}',
                style: const TextStyle(fontSize: 12, color: kMuted),
              ),
              const SizedBox(height: 6),
              Text(
                b.serviceNames.join(', '),
                style: const TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Est. ₹${b.payableTotal}${b.hasEnquiry ? ' + enquiry' : ''}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: kEspresso,
                    ),
                  ),
                  if (b.status != 'Cancelled')
                    TextButton(
                      onPressed: () => setState(() => b.status = 'Cancelled'),
                      child: const Text('Cancel'),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _visitTab() {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        NetworkPhoto(
          url: kHeroBannerUrl,
          fallbackIcon: Icons.storefront,
          height: 155,
          borderRadius: BorderRadius.circular(18),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Vinayak Parlour & Salon',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: kEspresso,
                ),
              ),
              const SizedBox(height: 6),
              const Text('Gents & Ladies Salon • Kothwali, Barmer'),
              const SizedBox(height: 4),
              const Text('Open Daily: 7:00 AM – 11:00 PM'),
              const SizedBox(height: 4),
              const Text('Google Rating: 4.1 ★'),
              const SizedBox(height: 14),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: kGold,
                  foregroundColor: kEspresso,
                ),
                icon: const Icon(Icons.star),
                label: const Text('Rate Us 5★ on Google'),
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Google Review Link'),
                    content: const SelectableText(googleReviewUrl),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
