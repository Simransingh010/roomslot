import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/data/remote_service/models/request_models/get_package_item_request_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

class PackageFinalScreen extends StatefulWidget {
  static const routeName = '/PackageFinalScreen';
  final String packageName;
  final String packageId;

  PackageFinalScreen({required this.packageName, required this.packageId});

  @override
  _PackageFinalScreenState createState() => _PackageFinalScreenState();
}

class _PackageFinalScreenState extends State<PackageFinalScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late BaseBloc _packageBloc;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _packageBloc = BaseBloc(); // Create a new instance of BaseBloc
    print(widget.packageId);
    _packageBloc.add(GetPackageItemEvents(
      getPackageItemRequestModel: GetPackageItemRequestModel(
        package_id: widget.packageId.toString(),
      ),
    ));
  }

  @override
  void dispose() {
    _tabController.dispose();
    _packageBloc.close(); // Don't forget to close the bloc when disposing
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return BlocProvider(
      create: (context) => _packageBloc,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Package: ${widget.packageName}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 0.4,
              fontSize: RSizes.fontSizeLg,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          bottom: TabBar(
            controller: _tabController,
            tabs: [
              Tab(text: 'LED Screens'),
              Tab(text: 'Hoardings'),
            ],
          ),
        ),
        body: BlocBuilder<BaseBloc, BaseState>(
          builder: (context, state) {
            if (state is BaseLoadingState) {
              return Center(child: CircularProgressIndicator());
            } else if (state is GetPackageItemSuccessState) {
              final items = state.getPckageItemResponseModel.data ?? [];
              return TabBarView(
                controller: _tabController,
                children: [
                  // _buildList(items, 'LED Screen'),
                  // _buildList(items, 'Hoarding'),
                ],
              );
            } else if (state is BaseErrorState) {
              return Center(child: Text('Error: ${state.message}'));
            } else {
              return Center(child: Text('Unexpected state'));
            }
          },
        ),
        bottomNavigationBar: BlocBuilder<BaseBloc, BaseState>(
          builder: (context, state) {
            if (state is GetPackageItemSuccessState &&
                state.getPckageItemResponseModel.data.isNotEmpty) {
              return Container(
                padding: EdgeInsets.all(16),
                child: GradientButton(
                  onPressed: () => _publishPackage(context),
                  text: 'Publish your Package',
                ),
              );
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }

  // // Widget _buildList(List<Data> items, String type) {
  // //   final filteredItems = items
  // //       .where((item) =>
  // //           (type == 'LED Screen' && item.ledScreen != null) ||
  // //           (type == 'Hoarding' && item.hoarding != null))
  // //       .toList();

  //   if (filteredItems.isEmpty) {
  //     return Center(child: Text('No $type available in this package'));
  //   }
  //   return ListView.builder(
  //     itemCount: filteredItems.length,
  //     itemBuilder: (context, index) {
  //       return _buildListItem(filteredItems[index], type);
  //     },
  //   );
  // }

  // // Widget _buildListItem(Data item, String type) {
  //   final itemData = type == 'LED Screen' ? item.ledScreen : item.hoarding;
  //   if (itemData == null) return SizedBox.shrink();

  //   return Card(
  //     margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  //     elevation: 2,
  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  //     child: Padding(
  //       padding: EdgeInsets.all(16),
  //       child: Row(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           _buildItemImage(itemData),
  //           SizedBox(width: 16),
  //           Expanded(
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text(
  //                   itemData.title ?? 'No Title',
  //                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
  //                 ),
  //                 SizedBox(height: 8),
  //                 _buildItemDetails(itemData),
  //               ],
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildItemImage(dynamic itemData) {
    final imageUrl = itemData.media?.isNotEmpty == true
        ? itemData.media?.first.originalUrl
        : null;
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[200],
      ),
      child: imageUrl != null
          ? Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.error, size: 40, color: Colors.grey[400]);
              },
            )
          : Icon(Icons.image, size: 40, color: Colors.grey[400]),
    );
  }

  Widget _buildItemDetails(dynamic itemData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
            'Size: ${itemData.widthSize ?? 'N/A'} x ${itemData.lengthSize ?? 'N/A'}'),
        Text('Area: ${itemData.areaSqft ?? 'N/A'} sqft'),
        Text('Location: ${itemData.serviceLocation ?? 'N/A'}'),
      ],
    );
  }

  void _publishPackage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Your package has been published'),
        duration: Duration(seconds: 2),
      ),
    );

    Future.delayed(Duration(seconds: 2), () {
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/DashboardScreen',
        (Route<dynamic> route) => false,
      );
    });
  }
}

class GradientButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  GradientButton({required this.onPressed, required this.text});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDarkMode
              ? [Colors.blue[700]!, Colors.blue[900]!]
              : [Colors.blue, Colors.blue[400]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
