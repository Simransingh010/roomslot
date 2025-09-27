import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/widgets/upload.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:hill_quest/data/remote_service/models/request_models/salient_feature_request_model.dart';
import 'package:hill_quest/utils/constants/colors.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:iconsax/iconsax.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart'; // Add this import

class LedAddSalientFeatures extends StatefulWidget {
  final String ledScreenId;
  final String itemType;

  const LedAddSalientFeatures({
    super.key,
    required this.ledScreenId,
    required this.itemType,
  });

  @override
  _AddSalientFeaturesState createState() => _AddSalientFeaturesState();
}

class _AddSalientFeaturesState extends State<LedAddSalientFeatures> {
  final BaseBloc _addSalientFeaturesBloc = BaseBloc();
  final List<String> _toDoItems = [];
  final TextEditingController _textController = TextEditingController();

  Widget _buildTextField(TextEditingController controller, String label) {
    final dark = RHelperFunctions.isDarkMode(context);
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle:
            TextStyle(color: dark ? Colors.white70 : Colors.grey, fontSize: 17),
        floatingLabelStyle:
            TextStyle(color: dark ? Colors.white : Colors.black),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: dark ? Colors.grey[800] : Colors.grey[200],
        contentPadding: EdgeInsets.symmetric(
            vertical: -1, horizontal: 16), // Adjusted vertical padding
      ),
      style: TextStyle(color: dark ? Colors.white : Colors.black),
    );
  }

  void _addToDoItem() {
    if (_textController.text.isNotEmpty) {
      String capitalizedText = _textController.text[0].toUpperCase() +
          _textController.text.substring(1);
      setState(() {
        _toDoItems.add(capitalizedText);
      });
      _addFeatureToBloc(capitalizedText);
      _textController.clear();
    }
  }

  void _addFeatureToBloc(String featureText) {
    print('Sending to SalientFeatureRequestModel:');
    print('feature_text: $featureText');
    print('item_type: ${widget.itemType}');
    print('item_id: ${widget.ledScreenId}');

    final feature = SalientFeatureRequestModel(
      feature_text: featureText,
      item_type: widget.itemType,
      item_id: widget.ledScreenId,
    );

    _addSalientFeaturesBloc.add(AddSalientFeaturesEvents(
      addSalientFeaturesRequestModel: feature,
    ));
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: EdgeInsets.all(10),
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: EdgeInsets.all(10),
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _skipToLEDList() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
          builder: (context) => const SellerBottomNavigationBar(
              selectedIndex: 1, initialTab: 'led')),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    print(
        'Item Type: ${widget.itemType}, LED Screen ID: ${widget.ledScreenId}');

    final dark = RHelperFunctions.isDarkMode(context);

    return BlocProvider(
      create: (context) => _addSalientFeaturesBloc,
      child: BlocConsumer<BaseBloc, BaseState>(
        listener: (context, state) {
          if (state is AddSalientFeaturesSuccessState) {
            _showSuccessSnackBar('Salient feature added successfully');
          } else if (state is BaseErrorState) {
            _showSuccessSnackBar('Error: ${state.message}');
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: dark ? Colors.grey[900] : Colors.white,
            appBar: AppBar(
              backgroundColor: dark ? Colors.grey[800] : Colors.white,
              title: Text(
                'Add Salient Features',
                style: TextStyle(
                  fontSize: RSizes.md + 2,
                  color: dark ? Colors.white : Colors.black,
                ),
              ),
              centerTitle: true,
              actions: [
                TextButton(
                  onPressed: _skipToLEDList,
                  child: Text('Skip',
                      style: TextStyle(
                          fontSize: RSizes.md,
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Please add the salient features of your property:",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: dark ? Colors.white : Colors.black,
                            ),
                      ),
                      SizedBox(height: RSizes.spaceBtwSections),
                      Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start, // Align items to the top
                        children: [
                          Expanded(
                            child: _buildTextField(
                              _textController,
                              'Enter a salient feature',
                            ),
                          ),
                          SizedBox(width: 8),
                          SizedBox(
                            height: 45, // Match the height of the TextFormField
                            child: Padding(
                              padding: EdgeInsets.zero,
                              child: ElevatedButton(
                                onPressed: _addToDoItem,
                                child: Text('Add'),
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Text(
                        "Added Features:",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _toDoItems.isEmpty
                      ? Center(
                          child: Text(
                            "No features added yet.",
                            style: TextStyle(
                                color: dark ? Colors.white60 : Colors.grey),
                          ),
                        )
                      : ListView.separated(
                          itemCount: _toDoItems.length,
                          separatorBuilder: (context, index) =>
                              Divider(height: 1),
                          itemBuilder: (context, index) {
                            return ListTile(
                              leading: CircleAvatar(
                                backgroundColor:
                                    dark ? Colors.grey[700] : Colors.grey[200],
                                child: Text(
                                  '${index + 1}',
                                  style: TextStyle(
                                    color: dark
                                        ? Colors.white
                                        : Theme.of(context).primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              title: Text(
                                _toDoItems[index],
                                style: TextStyle(
                                    color: dark ? Colors.white : Colors.black),
                              ),
                            );
                          },
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor: _toDoItems.length >= 2
                            ? RColors.primary
                            : Colors.grey,
                      ),
                      onPressed: _toDoItems.length >= 2
                          ? () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Upload(
                                    itemId: widget.ledScreenId,
                                    itemType: widget.itemType,
                                  ),
                                ),
                              );
                            }
                          : () {
                              _showErrorSnackBar(
                                  'Please add at least 2 features before proceeding.');
                            },
                      child: const Icon(Iconsax.arrow_right_3),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
