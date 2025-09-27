import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Home%20Screen/widgets/image_container.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/site_detail_noauth_screen.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/site_detail_screen.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_homepage_response_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SiteList extends StatelessWidget {
  const SiteList({
    required this.siteData,
    Key? key,
  }) : super(key: key);

  final List<Explore> siteData;

  Future<bool> _isUserLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString('access_token');
    return accessToken != null && accessToken.isNotEmpty;
  }

  void _navigateToSiteDetails(
      BuildContext context, Explore site, bool isLoggedIn) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => isLoggedIn
            ? SiteBookingScreen(siteData: site)
            : NoAuthSiteBookingScreen(siteData: site),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const ScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
        childAspectRatio: 1 / 1.75,
      ),
      itemCount: siteData.length,
      itemBuilder: (context, index) => _buildSiteCard(context, siteData[index]),
    );
  }

  Widget _buildSiteCard(BuildContext context, Explore site) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 4,
      child: InkWell(
        onTap: () async {
          final isLoggedIn = await _isUserLoggedIn();
          _navigateToSiteDetails(context, site, isLoggedIn);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageSection(context, site),
            Expanded(
              child: SingleChildScrollView(
                child: _buildCardContent(context, site),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection(BuildContext context, Explore site) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.22,
      child: Stack(
        children: [
          ImageContainer(
            width: double.infinity,
            height: double.infinity,
            borderRadius: 0,
            imageUrl: site.image ?? '',
          ),
          _buildImageGradient(),
          _buildPriceTag(context, site),
        ],
      ),
    );
  }

  Widget _buildImageGradient() {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withOpacity(0.6),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriceTag(BuildContext context, Explore site) {
    return Positioned(
      top: 12,
      right: 12,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          '\u20B9 ${site.price}',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildCardContent(BuildContext context, Explore site) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTitle(site),
          const SizedBox(height: 4),
          _buildLocation(site),
          const SizedBox(height: 4),
          _buildAvailabilityStatus(site),
          const SizedBox(height: 4),
          _buildDateRange(site),
          const SizedBox(height: 8),
          _buildViewDetailsButton(context, site),
        ],
      ),
    );
  }

  Widget _buildTitle(Explore site) {
    return Text(
      site.title?.split('.').lastOrNull ?? site.title ?? '',
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildLocation(Explore site) {
    return Row(
      children: [
        Icon(Icons.location_on, size: 14, color: Colors.grey[600]),
        const SizedBox(width: 2),
        Expanded(
          child: Text(
            site.serviceLocation ?? 'Location not available',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[700],
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildAvailabilityStatus(Explore site) {
    final status = site.availabilityStatus;
    final isAvailable = status.isCurrentlyAvailable;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          decoration: BoxDecoration(
            color: isAvailable
                ? Colors.green.withOpacity(0.1)
                : Colors.red.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: isAvailable
                  ? Colors.green.withOpacity(0.5)
                  : Colors.red.withOpacity(0.5),
            ),
          ),
          child: Text(
            isAvailable
                ? '✓ Available Now'
                : '⏰ Available from ${status.nextAvailableDate}',
            style: TextStyle(
              fontSize: 12,
              color: isAvailable ? Colors.green[700] : Colors.red[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateRange(Explore site) {
    return Row(
      children: [
        Icon(Icons.date_range, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            '${site.availabilityStatus.bookingRange.from} - ${site.availabilityStatus.bookingRange.to}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[700],
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildViewDetailsButton(BuildContext context, Explore site) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () async {
          final isLoggedIn = await _isUserLoggedIn();
          _navigateToSiteDetails(context, site, isLoggedIn);
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Text(
          'View Details',
          style: TextStyle(fontSize: 12),
        ),
      ),
    );
  }
}
