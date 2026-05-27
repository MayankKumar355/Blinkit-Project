import 'package:dowld/features/widgets/signUpScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../cubit/cubitState/themeCubit.dart';

class BlinkitAccountScreen extends StatefulWidget {
  const BlinkitAccountScreen({super.key});

  @override
  State<BlinkitAccountScreen> createState() => _BlinkitAccountScreenState();
}

class _BlinkitAccountScreenState extends State<BlinkitAccountScreen> {
  int _selectedThemeMode = 0;

  @override
  void initState() {
    super.initState();
    _loadThemeSettings();
  }

  Future<void> _loadThemeSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _selectedThemeMode = prefs.getInt('themeMode') ?? 0;
    });
  }

  Future<void> _updateTheme(BuildContext context, int modeIndex) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeMode', modeIndex);

    setState(() {
      _selectedThemeMode = modeIndex;
    });

    if (context.mounted) {
      context.read<ThemeCubit>().updateTheme(modeIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        bool isDarkMode = themeMode == ThemeMode.dark ||
            (themeMode == ThemeMode.system && MediaQuery.of(context).platformBrightness == Brightness.dark);

        Color backgroundColor = isDarkMode ? const Color(0xFF121212) : const Color(0xFFF4F6F8);
        Color cardColor = isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;
        Color textColor = isDarkMode ? Colors.white : Colors.black87;
        Color subTextColor = isDarkMode ? Colors.grey[400]! : Colors.grey;
        Color dividerColor = isDarkMode ? Colors.grey[800]! : const Color(0xFFEEEEEE);
        Color iconColor = isDarkMode ? Colors.white70 : Colors.black87;

        return Scaffold(
          backgroundColor: backgroundColor,
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  isDarkMode ? const Color(0xFF2C2505) : const Color(0xFFFDEB91),
                  backgroundColor,
                ],
                stops: const [0.0, 0.4],
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: CircleAvatar(
                          backgroundColor: cardColor,
                          radius: 20,
                          child: IconButton(
                            icon: Icon(Icons.arrow_back, color: iconColor, size: 20),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: cardColor,
                          child: Icon(
                            Icons.person,
                            size: 65,
                            color: isDarkMode ? Colors.grey[300] : const Color(0xFF424242),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Your account",
                          style: TextStyle(fontSize: 21, fontWeight: FontWeight.w600, color: textColor),
                        ),
                        Text("8005756597", style: TextStyle(fontSize: 10, color: subTextColor)),
                      ],
                    ),
                    const SizedBox(height: 15),
                    _buildBirthdayBanner(isDarkMode, textColor),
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
                    _buildAppearanceTile(cardColor, textColor),
                    const SizedBox(height: 10),
                    _buildInformationSection(cardColor, textColor, dividerColor),
                    _buildInPaymentSection(cardColor, textColor, dividerColor),
                    _buildInFeedingIndiaSection(cardColor, textColor, dividerColor),
                    _buildInOtherInformationSection(cardColor, textColor, dividerColor),
                    const SizedBox(height: 14),
                    Center(
                      child: SizedBox(
                        height: 115,
                        child: Text(
                            "blinkit",
                            style: GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.grey[500])
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBirthdayBanner(bool isDarkMode, Color textColor) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          colors: isDarkMode
              ? [const Color(0xFF3A2F0A), const Color(0xFF1E1E1E)]
              : [const Color(0xFFFDEB91), const Color(0xFFF4F6F8)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Add your birthday",
                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: textColor),
                ),
                const SizedBox(height: 6),
                Text("Enter details →", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.green)),
              ],
            ),
          ),
          Image.asset('assets/images/cake4.png', width: 40, height: 40, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.cake, size: 40, color: Colors.orange);
          }),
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
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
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

  Widget _buildAppearanceTile(Color cardColor, Color textColor) {
    String currentTheme = _selectedThemeMode == 0
        ? "Light"
        : _selectedThemeMode == 1
        ? "Dark"
        : "System";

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
          trailing: Text(
            currentTheme,
            style: TextStyle(
              fontSize: 12,
              color: textColor.withOpacity(0.7),
              fontWeight: FontWeight.w500,
            ),
          ),
          children: [
            _buildThemeOption("Light Theme", Icons.brightness_6_outlined, _selectedThemeMode == 0, 0, textColor),
            _buildThemeOption("Dark Theme", Icons.wb_sunny_outlined, _selectedThemeMode == 1, 1, textColor),
            _buildThemeOption("System Theme", Icons.dark_mode_outlined, _selectedThemeMode == 2, 2, textColor),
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
      trailing: Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_off, color: isSelected ? Colors.green : Colors.grey),
      onTap: () => _updateTheme(context, modeIndex),
    );
  }

  Widget _buildInformationSection(Color cardColor, Color textColor, Color dividerColor) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), child: Text("Your information", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textColor))),
            Divider(height: 1, thickness: 0.5, color: dividerColor),
            _buildListTile(Icons.book_outlined, "Address book", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.soup_kitchen_outlined, "Bookmarked recipes", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.favorite_border, "Your wishlist", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.description_outlined, "GST details", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.card_giftcard, "E-gift cards", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.note_add_outlined, "Your prescriptions", textColor),
          ],
        ),
      ),
    );
  }

  Widget _buildInPaymentSection(Color cardColor, Color textColor, Color dividerColor) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), child: Text("Payment and coupons", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textColor))),
            Divider(height: 1, thickness: 0.5, color: dividerColor),
            _buildListTile(Icons.wallet, "Blinkit Money", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.payment, "Payment settings", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.card_giftcard, "Claim Gift card", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.collections, "Your collected rewards", textColor),
          ],
        ),
      ),
    );
  }

  Widget _buildInFeedingIndiaSection(Color cardColor, Color textColor, Color dividerColor) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), child: Text("Feeding India", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textColor))),
            Divider(height: 1, thickness: 0.5, color: dividerColor),
            _buildListTile(Icons.format_color_text, "Your impact", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.receipt, "Get Feeding India receipt", textColor),
          ],
        ),
      ),
    );
  }

  Widget _buildInOtherInformationSection(Color cardColor, Color textColor, Color dividerColor) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), child: Text("Others", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textColor))),
            Divider(height: 1, thickness: 0.5, color: dividerColor),
            _buildListTile(Icons.ios_share_outlined, "Share the app", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.add_business_outlined, "About us", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.privacy_tip_outlined, "Account privacy", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.notification_add_outlined, "Notification preferences", textColor),
            Divider(height: 1, thickness: 0.5, indent: 40, color: dividerColor),
            _buildListTile(Icons.logout_sharp, "Log out", textColor, isLogout: true),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, Color textColor, {bool isLogout = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: GestureDetector(
        onTap: isLogout ? () => _logout(context) : null,
        child: Row(
          children: [
            Icon(icon, size: 18, color: isLogout ? Colors.red : textColor),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                title,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: isLogout ? Colors.red : textColor),
              ),
            ),
            const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Future<void> _logout(BuildContext context) async {
    bool confirm = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Log out?"),
        content: const Text("Kya aap sach mein logout karna chahte hain?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancel")),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text("Yes, Logout", style: TextStyle(color: Colors.red))),
        ],
      ),
    ) ?? false;

    if (confirm) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', false);
      await prefs.clear();

      if (context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const BlinkitSignUpScreen()),
              (route) => false,
        );
      }
    }
  }
}