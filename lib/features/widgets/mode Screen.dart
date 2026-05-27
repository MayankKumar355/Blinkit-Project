import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BlinkitAccountScreen extends StatefulWidget {
  const BlinkitAccountScreen({super.key});

  @override
  State<BlinkitAccountScreen> createState() => _BlinkitAccountScreenState();
}

class _BlinkitAccountScreenState extends State<BlinkitAccountScreen> {

  int _selectedThemeMode = 1;

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = _selectedThemeMode == 2;

    Color backgroundColor = isDarkMode ? const Color(0xFF121212) : const Color(0xFFF4F6F8);
    Color cardColor = isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;
    Color textColor = isDarkMode ? Colors.white : Colors.black87;
    Color subTextColor = isDarkMode ? Colors.grey[400]! : Colors.grey;
    Color dividerColor = isDarkMode ? Colors.grey[800]! : const Color(0xFFEEEEEE);

    return Scaffold(
      backgroundColor: backgroundColor, // Base Scaffold background
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              isDarkMode ? const Color(0xFF2C2505) : const Color(0xFFFDEB91), // Top Gradient color
              backgroundColor,
            ],
            stops: const [0.0, 0.4],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // --- 1. Custom Back Button ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: CircleAvatar(
                      backgroundColor: cardColor,
                      radius: 20,
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, color: textColor, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ),

                // --- 2. Profile Section ---
                Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: cardColor,
                      child: Icon(Icons.person, size: 65,
                          color: isDarkMode ? Colors.grey[300] : const Color(0xFF424242)
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Your account",
                      style: TextStyle(fontSize: 21, fontWeight: FontWeight.w600, color: textColor),
                    ),
                    Text(
                      "8005756597",
                      style: TextStyle(fontSize: 10, color: subTextColor),
                    ),
                  ],
                ),

                const SizedBox(height: 15),
                _buildBirthdayBanner(isDarkMode),

                // Quick Action Cards
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Row(
                    children: [
                      _buildQuickActionCard(Icons.shopping_basket_outlined, "Your orders", cardColor, textColor),
                      const SizedBox(width: 10),
                      _buildQuickActionCard(Icons.account_balance_wallet_outlined, "Blinkit\nMoney", cardColor, textColor),
                      const SizedBox(width: 10),
                      _buildQuickActionCard(Icons.chat_bubble_outline, "Need help?", cardColor, textColor),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Appearance Expandable Tile
                _buildAppearanceTile(cardColor, textColor),
                const SizedBox(height: 10),

                // Form Sections
                _buildSection("Your information", [
                  _buildListTile(Icons.book_outlined, "Address book", textColor, dividerColor),
                  _buildListTile(Icons.soup_kitchen_outlined, "Bookmarked recipes", textColor, dividerColor),
                  _buildListTile(Icons.favorite_border, "Your wishlist", textColor, dividerColor),
                  _buildListTile(Icons.description_outlined, "GST details", textColor, dividerColor),
                  _buildListTile(Icons.card_giftcard, "E-gift cards", textColor, dividerColor),
                  _buildListTile(Icons.note_add_outlined, "Your prescriptions", textColor, dividerColor),
                ], cardColor, textColor, dividerColor),

                _buildSection("Payment and coupons", [
                  _buildListTile(Icons.wallet, "Blinkit Money", textColor, dividerColor),
                  _buildListTile(Icons.payment, "Payment settings", textColor, dividerColor),
                  _buildListTile(Icons.card_giftcard, "Claim Gift card", textColor, dividerColor),
                  _buildListTile(Icons.collections, "Your collected rewards", textColor, dividerColor),
                ], cardColor, textColor, dividerColor),

                _buildSection("Feeding India", [
                  _buildListTile(Icons.format_color_text, "Your impact", textColor, dividerColor),
                  _buildListTile(Icons.receipt, "Get Feeding India receipt", textColor, dividerColor),
                ], cardColor, textColor, dividerColor),

                _buildSection("More Information", [
                  _buildListTile(Icons.ios_share_outlined, "Share the app", textColor, dividerColor),
                  _buildListTile(Icons.add_business_outlined, "About us", textColor, dividerColor),
                  _buildListTile(Icons.privacy_tip_outlined, "Account privacy", textColor, dividerColor),
                  _buildListTile(Icons.notification_add_outlined, "Notification preferences", textColor, dividerColor),
                  _buildListTile(Icons.logout_sharp, "Log out", textColor, dividerColor),
                ], cardColor, textColor, dividerColor),

                const SizedBox(height: 14),
                Center(
                  child: SizedBox(
                    height: 115,
                    child: Text(
                      "blinkit",
                      style: GoogleFonts.poppins(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[500],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Appearance Tile Helper ---
  Widget _buildAppearanceTile(Color cardColor, Color textColor) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          iconColor: textColor,
          collapsedIconColor: textColor,
          leading: Icon(Icons.wb_sunny_outlined, color: textColor, size: 18),
          title: Text(
            "Appearance",
            style: TextStyle(fontSize: 12, color: textColor),
          ),
          children: [
            _buildThemeOption("System Theme", Icons.brightness_6_outlined, _selectedThemeMode == 0, 0, textColor),
            _buildThemeOption("Light Theme", Icons.wb_sunny_outlined, _selectedThemeMode == 1, 1, textColor),
            _buildThemeOption("Dark Theme", Icons.dark_mode_outlined, _selectedThemeMode == 2, 2, textColor),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeOption(String title, IconData icon, bool isSelected, int modeIndex, Color textColor) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(icon, color: textColor, size: 18),
      title: Text(title, style: TextStyle(fontSize: 12, color: textColor)),
      trailing: Icon(
        isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
        color: isSelected ? Colors.green : Colors.grey,
      ),
      onTap: () {
        // setState use kiya taaki full screen colors dynamically reload ho jayein
        setState(() {
          _selectedThemeMode = modeIndex;
        });
      },
    );
  }

  // --- Reusable Generic Section Wrapper ---
  Widget _buildSection(String heading, List<Widget> tiles, Color cardColor, Color textColor, Color dividerColor) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16), // Rounded look from all sides
        ),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                heading,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textColor, letterSpacing: -0.3),
              ),
            ),
            Divider(height: 1, thickness: 0.5, color: dividerColor),
            ...tiles,
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, Color textColor, Color dividerColor) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(icon, size: 18, color: textColor),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: textColor),
                ),
              ),
              const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
            ],
          ),
        ),
        Divider(height: 1, thickness: 0.5, indent: 45, color: dividerColor),
      ],
    );
  }

  Widget _buildBirthdayBanner(bool isDarkMode) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          colors: [
            isDarkMode ? const Color(0xFF3A3311) : const Color(0xFFFDEB91),
            isDarkMode ? const Color(0xFF242424) : const Color(0xFFF4F6F8),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Add your birthday",
                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: isDarkMode ? Colors.white : Colors.black),
                ),
                const SizedBox(height: 6),
                Text(
                  "Enter details →",
                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.green),
                ),
              ],
            ),
          ),
          Image.asset('assets/images/cake4.png', width: 40, height: 40, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => const Icon(Icons.cake, size: 30, color: Colors.red)),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard(IconData icon, String label, Color cardColor, Color textColor) {
    return Expanded(
      child: Container(
        height: 96,
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 29, color: textColor),
            const SizedBox(height: 10),
            Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: textColor)),
          ],
        ),
      ),
    );
  }
}