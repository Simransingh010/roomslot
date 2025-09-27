import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/data/remote_service/models/request_models/get_package_item_request_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_pckage_item_response_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

class SellerPackageDetailScreen extends StatefulWidget {
  final String packageName;
  final String packageId;

  SellerPackageDetailScreen(
      {required this.packageName, required this.packageId});

  @override
  _SellerPackageDetailScreenState createState() =>
      _SellerPackageDetailScreenState();
}

class _SellerPackageDetailScreenState extends State<SellerPackageDetailScreen> {
  late BaseBloc _packageBloc;

  @override
  void initState() {
    super.initState();
    _packageBloc = BaseBloc();
    _packageBloc.add(GetPackageItemEvents(
      getPackageItemRequestModel: GetPackageItemRequestModel(
        package_id: widget.packageId,
      ),
    ));
  }

  @override
  void dispose() {
    _packageBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _packageBloc,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Package: ${widget.packageName}',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Theme.of(context).primaryColor,
        ),
        body: BlocBuilder<BaseBloc, BaseState>(
          builder: (context, state) {
            if (state is BaseLoadingState) {
              return Center(child: CircularProgressIndicator());
            } else if (state is GetPackageItemSuccessState) {
              final items = state.getPckageItemResponseModel.data;
              return _buildList(items);
            } else if (state is BaseErrorState) {
              return _buildErrorWidget(state.message);
            } else {
              return _buildErrorWidget('Unexpected state');
            }
          },
        ),
      ),
    );
  }

  Widget _buildList(List<Datum> items) {
    if (items.isEmpty) {
      return Center(child: Text('No items available in this package'));
    }
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return _buildListItem(items[index]);
      },
    );
  }

  Widget _buildListItem(Datum item) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          // Handle item tap
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // _buildItemImage(item),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.itemDetails.title,
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Created by: ${item.createdByName}',
                          style:
                              TextStyle(color: Colors.grey[600], fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  // _buildPopupMenu(),
                ],
              ),
              SizedBox(height: 12),
              _buildItemDetails(item),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _buildItemImage(Datum item) {
  //   return Container(
  //     width: 80,
  //     height: 80,
  //     decoration: BoxDecoration(
  //       color: Colors.grey[200],
  //       borderRadius: BorderRadius.circular(8),
  //       image: DecorationImage(
  //         image: NetworkImage(item.itemDetails.imageUrl ?? ''),
  //         fit: BoxFit.cover,
  //       ),
  //     ),
  //     child: item.itemDetails.imageUrl == null
  //         ? Icon(Icons.image, size: 40, color: Colors.grey[400])
  //         : null,
  //   );
  // }

  Widget _buildItemDetails(Datum item) {
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: [
        _buildDetailChip(Icons.straighten,
            '${item.itemDetails.widthSize} x ${item.itemDetails.lengthSize}'),
        _buildDetailChip(
            Icons.square_foot, '${item.itemDetails.areaSqft} sqft'),
        _buildDetailChip(Icons.calendar_today, _formatDate(item.createdAt)),
      ],
    );
  }

  Widget _buildDetailChip(IconData icon, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[800])),
        ],
      ),
    );
  }

  Widget _buildPopupMenu() {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert, color: Colors.grey[600]),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onSelected: (value) {
        if (value == 'delete') {
          _showDeleteConfirmation();
        } else if (value == 'edit') {
          _navigateToEditScreen();
        }
      },
      itemBuilder: (BuildContext context) {
        return <PopupMenuEntry<String>>[
          PopupMenuItem<String>(
            value: 'edit',
            child: ListTile(
              leading: Icon(Icons.edit, color: Colors.blue),
              title: Text('Edit'),
              contentPadding: EdgeInsets.zero,
            ),
          ),
          PopupMenuItem<String>(
            value: 'delete',
            child: ListTile(
              leading: Icon(Icons.delete, color: Colors.red),
              title: Text('Delete'),
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ];
      },
    );
  }

  Widget _buildErrorWidget(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 48, color: Colors.red),
          SizedBox(height: 16),
          Text(
            'Error: $message',
            style: TextStyle(fontSize: 16, color: Colors.red),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              // Retry loading the data
              _packageBloc.add(GetPackageItemEvents(
                getPackageItemRequestModel: GetPackageItemRequestModel(
                  package_id: widget.packageId,
                ),
              ));
            },
            child: Text('Retry'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _showDeleteConfirmation() {
    // Implement delete confirmation dialog
  }

  void _navigateToEditScreen() {
    // Implement navigation to edit screen
  }
}
