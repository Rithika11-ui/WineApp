import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  // Brand Identity Colors
  final Color wineRed = const Color(0xFF640D14);
  final Color charcoal = const Color(0xFF2D2D2D);
  final Color creamBg = const Color(0xFFfffaed);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBg,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              _buildSearchBar(),

              const SizedBox(height: 30),
              _buildSectionHeader("Collections", showSeeAll: false),
              const SizedBox(height: 15),
              _buildCategoryList(),

              const SizedBox(height: 30),
              _buildHeroBanner(),

              const SizedBox(height: 35),
              _buildSectionHeader("Sommelier Picks"),
              const SizedBox(height: 20),
              _buildHorizontalWineList([
                [
                  'Château Margaux',
                  '2015',
                  '\$450',
                  'assets/images/BestS1.png',
                  '98',
                ],
                [
                  'Cloudy Bay',
                  '2021',
                  '\$85',
                  'assets/images/BestS2.png',
                  '92',
                ],
                [
                  'Thera Anima',
                  '2021',
                  '\$125',
                  'assets/images/BestS3.png',
                  '95',
                ],
              ]),

              const SizedBox(height: 35),
              _buildSectionHeader("Shop by Occasion", showSeeAll: false),
              const SizedBox(height: 15),
              _buildOccasionGrid(),

              // Tightened gap before New Arrivals
              const SizedBox(height: 35),
              _buildSectionHeader("New Arrivals"),
              const SizedBox(height: 20),
              _buildHorizontalWineList([
                [
                  'Catena Zapata',
                  '2020',
                  '\$110',
                  'assets/images/New5.png',
                  '94',
                ],
                [
                  'Whispering Angel',
                  '2022',
                  '\$45',
                  'assets/images/New1.png',
                  '91',
                ],
                [
                  'Veuve Clicquot',
                  'NV',
                  '\$75',
                  'assets/images/New2.png',
                  '93',
                ],
              ]),

              const SizedBox(height: 35),
              _buildSectionHeader("Our Heritage", showSeeAll: false),
              const SizedBox(height: 15),
              _buildStoryCard(),

              const SizedBox(height: 30),

              _buildMinimalSignature(),

              // Vital padding for the floating navigation bar
              const SizedBox(height: 140),
            ],
          ),
        ),
      ),
    );
  }

  // --- APP BAR & NAVIGATION ACTIONS ---
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      toolbarHeight: 80,
      backgroundColor: Colors.transparent,
      elevation: 0,
      leadingWidth: 70,
      leading: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: Image.asset('assets/images/logo.png', height: 25),
        ),
      ),
      title: Text(
        "CAVAS WINE",
        style: TextStyle(
          color: charcoal,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
          fontSize: 18,
        ),
      ),
      actions: [
        _buildAppBarAction(Icons.location_on_outlined),
        const SizedBox(width: 15),
        _buildAppBarAction(Icons.shopping_bag_outlined),
        const SizedBox(width: 20),
      ],
    );
  }

  Widget _buildAppBarAction(IconData icon) => Container(
    padding: const EdgeInsets.all(8),
    decoration: const BoxDecoration(
      color: Colors.white,
      shape: BoxShape.circle,
    ),
    child: Icon(icon, color: charcoal, size: 20),
  );

  // --- SEARCH & DISCOVERY ---
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: const TextField(
        decoration: InputDecoration(
          icon: Icon(Icons.search, color: Colors.grey),
          hintText: "Find your vintage...",
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 45,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildCategoryPill("All Wines", true),
          _buildCategoryPill("Red", false),
          _buildCategoryPill("White", false),
          _buildCategoryPill("Sparkling", false),
        ],
      ),
    );
  }

  Widget _buildCategoryPill(String label, bool isSelected) => Container(
    margin: const EdgeInsets.only(right: 10),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    decoration: BoxDecoration(
      color: isSelected ? wineRed : Colors.white,
      borderRadius: BorderRadius.circular(25),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: isSelected ? Colors.white : charcoal,
        fontSize: 13,
      ),
    ),
  );

  
  Widget _buildHorizontalWineList(List<List<String>> wines) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: wines
            .map(
              (wine) => Padding(
                padding: const EdgeInsets.only(right: 20),
                child: _buildWineCard(
                  wine[0],
                  wine[1],
                  wine[2],
                  wine[3],
                  wine[4],
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildWineCard(
    String title,
    String year,
    String price,
    String imgPath,
    String rating,
  ) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Center(
                child: Image.asset(imgPath, height: 150, fit: BoxFit.contain),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.amber[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "$rating pts",
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(year, style: const TextStyle(color: Colors.grey, fontSize: 11)),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              Icon(Icons.opacity, size: 12, color: wineRed),
              const Text(
                " Full Body",
                style: TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                price,
                style: TextStyle(
                  color: wineRed,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              CircleAvatar(
                radius: 14,
                backgroundColor: wineRed,
                child: const Icon(Icons.add, color: Colors.white, size: 16),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- LIFESTYLE & STORY ---
  Widget _buildOccasionGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.4,
      padding: EdgeInsets.zero, 
      children: [
        _buildOccasionCard("Date Night", "assets/images/day.png"),
        _buildOccasionCard("Gift Box", "assets/images/night.png"),
        _buildOccasionCard("Dinner Party", "assets/images/daynight.png"),
        _buildOccasionCard("Cellar Stock", "assets/images/banner2.png"),
      ],
    );
  }

  Widget _buildOccasionCard(String title, String imagePath) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black.withOpacity(0.8), Colors.transparent],
          ),
        ),
        padding: const EdgeInsets.all(12),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStoryCard() {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        image: const DecorationImage(
          image: AssetImage('assets/images/Event.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black.withOpacity(0.8), Colors.transparent],
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "THE SOUL OF THE SOIL",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "Discover the 100-year legacy of our estate.",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMinimalSignature() {
    return Center(
      child: Column(
        children: [
          Opacity(
            opacity: 0.5,
            child: Image.asset(
              'assets/images/logo.png',
              width: 45,
            ), // Tightened size
          ),
          const SizedBox(height: 12),
          Text(
            "CURATED BY CAVAS • EST 1924",
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 3,
              color: charcoal.withOpacity(0.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, {bool showSeeAll = true}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        if (showSeeAll)
          const Text(
            "See All",
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
      ],
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        image: const DecorationImage(
          image: AssetImage('assets/images/banner5.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.5), Colors.transparent],
            begin: Alignment.centerLeft,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Exclusive\nVintage",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "30% OFF",
              style: TextStyle(
                color: Colors.amber,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
