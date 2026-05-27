import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:location/location.dart' as gps_popup;

import '../cubit/cubitState/themeCubit.dart';
import '../cubit/cubitState/homeCubit.dart';

class BlinkitLocationSheet extends StatelessWidget {
  const BlinkitLocationSheet({super.key});
  Future<bool> _requestToEnableGPS() async {
    gps_popup.Location locationService = gps_popup.Location();
    bool serviceEnabled = await locationService.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await locationService.requestService();
    }
    return serviceEnabled;
  }

  Future<void> _getUserCurrentLocation(BuildContext context) async {
    bool serviceEnabled;
    LocationPermission permission;

    try {
      serviceEnabled = await _requestToEnableGPS();
      if (!serviceEnabled) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Bina GPS enable kiye location fetch nahi ho sakti.")),
          );
        }
        return;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Location permission denied.")),
            );
          }
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Location permission permanently denied. Enable from settings.")),
          );
        }
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String fullFetchedAddress = "${place.name}, ${place.subLocality}, ${place.locality}, ${place.postalCode}";

        if (context.mounted) {
          context.read<HeaderCubit>().updateAddress(fullFetchedAddress);
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Location updated successfully!"), backgroundColor: Colors.green),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error fetching location: $e")),
        );
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        final bool isDarkMode = themeMode == ThemeMode.dark ||
            (themeMode == ThemeMode.system && MediaQuery.of(context).platformBrightness == Brightness.dark);

        final Color sheetBg = isDarkMode ? const Color(0xFF121212) : const Color(0xFFF3F4F6);
        final Color cardBg = isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;
        final Color primaryText = isDarkMode ? Colors.white : const Color(0xFF111827);
        final Color secondaryText = isDarkMode ? Colors.white70 : Colors.black54;
        final Color locationBannerBg = isDarkMode ? const Color(0x2201919) : Colors.red.shade50;
        final Color dividerColor = isDarkMode ? Colors.white10 : Colors.grey.shade100;

        return Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none,
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.85,
              decoration: BoxDecoration(
                color: sheetBg,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: sheetBg,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(7.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Container(
                              height: 56,
                              decoration: BoxDecoration(
                                color: locationBannerBg,
                                borderRadius: BorderRadius.circular(12),
                                border: isDarkMode ? Border.all(color: Colors.red.withOpacity(0.2), width: 0.5) : null,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(Icons.location_off_outlined, color: isDarkMode ? Colors.red.shade300 : Colors.black, size: 28),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Device location not enabled",
                                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: primaryText),
                                          ),
                                          const Text(
                                            "Enable for a better delivery experience",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 55,
                                      height: 25,
                                      child: ElevatedButton(
                                        onPressed: () => _getUserCurrentLocation(context),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xFF16A34A),
                                          foregroundColor: Colors.white,
                                          elevation: 0,
                                          padding: EdgeInsets.zero,
                                          minimumSize: Size.zero,
                                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                        ),
                                        child: const Text(
                                          "Enable",
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "Select delivery location",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: primaryText,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Padding(
                              padding: const EdgeInsets.all(3.0),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                  color: cardBg,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
                                ),
                                child: TextField(
                                  style: TextStyle(color: primaryText),
                                  decoration: InputDecoration(
                                    icon: Icon(Icons.search, color: isDarkMode ? Colors.white60 : Colors.black, size: 22),
                                    hintText: "Search for area, street name...",
                                    border: InputBorder.none,
                                    hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: _buildWhiteTile(
                                color: cardBg,
                                child: Column(
                                  children: [
                                    _buildActionRow(
                                      Icons.my_location,
                                      "Use current location",
                                      isDarkMode,
                                      onTap: () => _getUserCurrentLocation(context),
                                    ),
                                    Divider(height: 1, color: dividerColor),
                                    _buildActionRow(Icons.add, "Add new address", isDarkMode, onTap: () {}),
                                    Divider(height: 1, color: dividerColor),
                                    const SizedBox(height: 5),
                                    ListTile(
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                      leading: Container(
                                        width: 34,
                                        height: 34,
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                            color: Colors.green,
                                            borderRadius: BorderRadius.circular(8)),
                                        child: Image.asset(
                                          "assets/images/whatsap.png",
                                          fit: BoxFit.contain,
                                          errorBuilder: (context, error, stackTrace) =>
                                          const Icon(Icons.image, color: Colors.white, size: 20),
                                        ),
                                      ),
                                      title: Text(
                                        ' Request address from someone else',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: isDarkMode ? Colors.white : Colors.black87,
                                        ),
                                      ),
                                      trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            _buildIntegrationTile(
                              iconBg: Colors.red,
                              title: "Import from address form Zomato",
                              img: 'assets/images/Zomato-Logo.png',
                              cardBg: cardBg,
                              textColor: isDarkMode ? Colors.white : Colors.black87,
                              isDarkMode: isDarkMode,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Text(
                                "Your Saved Address",
                                style: TextStyle(fontSize: 12, color: primaryText, letterSpacing: 0.5),
                              ),
                            ),
                            _buildSavedAddressCard(cardBg, primaryText, secondaryText, isDarkMode),
                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: -60,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDarkMode ? Colors.grey.shade800 : const Color(0xFF1F2937),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 21),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildWhiteTile({required Widget child, required Color color}) {
    return Container(
      height: 159,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  Widget _buildActionRow(IconData icon, String title, bool isDarkMode, {required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: isDarkMode ? Colors.green.shade400 : Colors.green.shade800, size: 20),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: isDarkMode ? Colors.green.shade400 : Colors.green.shade800,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Colors.grey,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntegrationTile({
    required String img,
    required Color iconBg,
    required String title,
    required Color cardBg,
    required Color textColor,
    required bool isDarkMode,
  }) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDarkMode ? Colors.white10 : Colors.grey.shade100),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          leading: Container(
            width: 34,
            height: 34,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(8)),
            child: Image.asset(
              img,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.image, color: Colors.white, size: 20),
            ),
          ),
          title: Text(title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: textColor,
              )),
          trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
        ),
      ),
    );
  }

  Widget _buildSavedAddressCard(Color cardBg, Color primaryText, Color secondaryText, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDarkMode ? Colors.white12 : Colors.white70,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.home_outlined, color: Color(0xFFD97706)),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Home", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: primaryText)),
                      const SizedBox(height: 4),
                      Text(
                        "261/636, Behind saryu apartment, Pratap Nagar, Jaipur",
                        style: TextStyle(color: secondaryText, fontSize: 12, fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const SizedBox(width: 59),
                _buildSmallRoundIcon(Icons.more_horiz, isDarkMode),
                const SizedBox(width: 5),
                _buildSmallRoundIcon(Icons.ios_share_rounded, isDarkMode),
              ],
            ),
            const SizedBox(height: 15),
            Container(
              height: 59,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDarkMode ? const Color(0xFF2C221A) : const Color(0xFFFFF7ED),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.black45 : Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
                    ),
                    child: Icon(Icons.ios_share_rounded, size: 14, color: isDarkMode ? Colors.green.shade400 : Colors.green.shade800),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Text(
                      "Now share your addresses with friends and family",
                      style: TextStyle(
                        color: isDarkMode ? const Color(0XFFD0A98C) : const Color(0XFFA67B5B),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  CircleAvatar(
                      backgroundColor: isDarkMode ? const Color(0XFFD0A98C) : const Color(0XFFA67B5B),
                      minRadius: 9,
                      child: Icon(Icons.close, size: 10, color: isDarkMode ? Colors.black : Colors.white)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSmallRoundIcon(IconData icon, bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
      ),
      child: Icon(icon, size: 12, color: isDarkMode ? Colors.green.shade400 : Colors.green.shade800),
    );
  }
}