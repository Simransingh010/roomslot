import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
import 'package:hill_quest/Customer/features/authentication/screens/CartScreen/cart_controller.dart';
import 'package:hill_quest/data/remote_service/models/request_models/checkout_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/remove_from_cart_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/update_cart_request_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../data/remote_service/models/response_models/get_cart_items_response_model.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'package:hill_quest/wallet/wallet_screen.dart';
import 'package:intl/intl.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final BaseBloc _updateCartItem = BaseBloc();
  final BaseBloc _removeCartItem = BaseBloc();
  final BaseBloc _checkout = BaseBloc();
  bool _isRefreshing = false;
  double totalCost = 0.0;
  String? userEmail;
  String? userName;
  String? userPhoneNumber;
  final CartController cartController = Get.find<CartController>();
  DateTime? bookingStartDate;
  DateTime? bookingEndDate;
  Map<int, DateTime> itemBookingEndDates = {};

  @override
  void initState() {
    super.initState();
    _updateCartItem.add(GetCartItemEvents());
    _removeCartItem.stream.listen((state) {
      if (state is RemoveCartSuccessState) {
        _updateCartItem.add(GetCartItemEvents());
      }
    });

    _checkout.stream.listen((state) {
      if (state is CheckoutSuccessState) {
        print("Checkout successful, showing animation");
        _showSuccessAndNavigate();
      } else if (state is BaseErrorState &&
          state.message == "Insufficient balance") {
        _showInsufficientBalanceDialog();
      }
    });

    // Update cart item count when cart items are fetched
    _updateCartItem.stream.listen((state) {
      if (state is GetCartItemSuccessState) {
        cartController.updateItemCount(
            state.getCartItemsResponseModel?.cartItems.length ?? 0);
      }
    });

    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userEmail = prefs.getString('user_email');
      userName = prefs.getString('user_name');
      userPhoneNumber = prefs.getString('user_phone_number');
    });
  }

  Future<void> _refreshCart() async {
    setState(() {
      _isRefreshing = true;
    });
    _updateCartItem.add(GetCartItemEvents());
    // Simulate a delay to show the animation
    await Future.delayed(Duration(seconds: 2));
    setState(() {
      _isRefreshing = false;
    });
  }

  void _showSuccessAndNavigate() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Lottie.asset(
                'assets/success.json',
                width: 200,
                height: 200,
                fit: BoxFit.contain,
              ),
              Text(
                'Order Successful!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );

    Future.delayed(Duration(seconds: 2), () {
      Navigator.of(context).pop(); // Close the dialog
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => MyBottomNavigationBar(
            selectedIndex: 0,
          ),
        ),
        (Route<dynamic> route) => false,
      );
    });
  }

  void _initiateCheckout() {
    final currentState = _updateCartItem.state;

    if (currentState is GetCartItemSuccessState) {
      final cartResponse = currentState.getCartItemsResponseModel;

      if (cartResponse != null) {
        final checkoutRequest = CheckoutRequestModel(
          cart_id: cartResponse.cartItems[0].cartId.toString(),
          payment_method: 'default',
        );

        _checkout.add(CheckoutEvents(checkoutRequestModel: checkoutRequest));
      } else {
        print('Cart data is not available for checkout');
      }
    } else {
      print('Invalid state for checkout');
    }
  }

  void _showInsufficientBalanceDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10.0,
                  offset: Offset(0.0, 10.0),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red[100],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.account_balance_wallet,
                    color: Colors.red,
                    size: 40,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Insufficient Balance',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'You don\'t have enough balance to complete this purchase.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    TextButton(
                      child: Text(
                        'Cancel',
                        style: TextStyle(fontSize: 18),
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      ),
                      child: Text(
                        'Recharge',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => WalletScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void calculateBookingDates(CartItem item) {
    if (item.itemDetails.availabilityStatus == null) return;

    // Parse the next available date as start date
    bookingStartDate =
        DateTime.parse(item.itemDetails.availabilityStatus!.nextAvailableDate);

    // Calculate end date based on quantity (months)
    if (bookingStartDate != null) {
      DateTime calculatedEndDate = DateTime(
        bookingStartDate!.year,
        bookingStartDate!.month + item.quantity,
        bookingStartDate!.day,
      );

      // Parse the maximum allowed booking date
      DateTime maxBookingDate =
          DateTime.parse(item.itemDetails.bookingPeriod?.availableTo ?? '');

      // Ensure the calculated end date doesn't exceed the maximum allowed date
      bookingEndDate = calculatedEndDate.isAfter(maxBookingDate)
          ? maxBookingDate
          : calculatedEndDate;

      itemBookingEndDates[item.id] = bookingEndDate!;
    }
  }

  void updateQuantity(CartItem item, String action) {
    // Early return if availabilityStatus is null
    if (item.itemDetails.availabilityStatus == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Booking information not available'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Get the start and max dates
    DateTime startDate =
        DateTime.parse(item.itemDetails.availabilityStatus!.nextAvailableDate);
    DateTime maxBookingDate =
        DateTime.parse(item.itemDetails.bookingPeriod?.availableTo ?? '');

    if (action == "increment") {
      // Calculate the potential new end date
      DateTime potentialEndDate = DateTime(
        startDate.year,
        startDate.month + (item.quantity + 1),
        startDate.day,
      );

      // Check if the new end date would exceed the maximum allowed date
      if (potentialEndDate.isAfter(maxBookingDate)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Cannot extend booking beyond available date range'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
    } else if (action == "decrement") {
      // Check minimum booking duration
      if (item.quantity <= 1) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Minimum booking duration is 1 month'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
    }

    // If all validations pass, update the cart
    _updateCartItem.add(UpdateCartEvents(
      updateCartRequestModel: UpdateCartRequestModel(
        cartItemId: item.id.toString(),
        action: action,
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = RHelperFunctions.isDarkMode(context);
    final accentColor = theme.colorScheme.secondary;

    return BlocProvider(
      create: (context) => BaseBloc(),
      child: BlocConsumer<BaseBloc, BaseState>(
        bloc: _updateCartItem,
        listener: (context, state) {
          if (state is UpdateCartSuccessState ||
              state is AddToCartSuccessState ||
              state is RemoveCartSuccessState) {
            _updateCartItem.add(GetCartItemEvents());
          }
        },
        builder: (context, state) {
          if (state is BaseLoadingState) {
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  'My Bag',
                  style: TextStyle(
                    color: dark ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: RSizes.fontSizeLg,
                  ),
                ),
              ),
              body: Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: ListView.builder(
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Container(
                        width: double.infinity,
                        height: 20.0,
                        color: Colors.white,
                      ),
                    );
                  },
                ),
              ),
            );
          } else if (state is GetCartItemSuccessState) {
            final cartItems = state.getCartItemsResponseModel?.cartItems ?? [];
            totalCost = (state.getCartItemsResponseModel?.cartSubtotal ?? 0.0)
                .toDouble();
            final subTotal =
                state.getCartItemsResponseModel?.cartSubtotal ?? 0.0;

            return Scaffold(
              appBar: AppBar(
                title: Text(
                  'My Bag',
                  style: TextStyle(
                    color: dark ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: RSizes.fontSizeLg,
                  ),
                ),
                backgroundColor: dark ? Colors.grey[900] : Colors.white,
                elevation: 0,
              ),
              body: Stack(
                children: [
                  NotificationListener<ScrollNotification>(
                    onNotification: (scrollNotification) {
                      if (scrollNotification is ScrollStartNotification) {
                        if (scrollNotification.metrics.pixels ==
                            scrollNotification.metrics.minScrollExtent) {
                          _refreshCart();
                        }
                      }
                      return false;
                    },
                    child: cartItems.isEmpty
                        ? Center(
                            child: Text(
                              'Your cart is empty',
                              style: TextStyle(
                                fontSize: 18,
                                color: dark ? Colors.white : Colors.black,
                              ),
                            ),
                          )
                        : ListView(
                            children: [
                              ...cartItems.map((item) => CartItemWidget(
                                    item: item,
                                    itemCount: item.quantity,
                                    onRemove: () {
                                      _removeCartItem.add(RemoveCartEvents(
                                        removeCartRequestModel:
                                            RemoveCartRequestModel(
                                          cart_item_id: item.id.toString(),
                                        ),
                                      ));
                                    },
                                    onIncrement: () {
                                      updateQuantity(item, "increment");
                                    },
                                    onDecrement: () {
                                      updateQuantity(item, "decrement");
                                    },
                                  )),
                              if (cartItems.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Order Total',
                                            style: TextStyle(
                                              fontSize: 16.0,
                                              fontWeight: FontWeight.w500,
                                              color: dark
                                                  ? Colors.white
                                                  : Colors.black,
                                            ),
                                          ),
                                          Text(
                                            '₹${totalCost.toStringAsFixed(2)}',
                                            style: TextStyle(
                                              fontSize: 16.0,
                                              fontWeight: FontWeight.bold,
                                              color: dark
                                                  ? Colors.white
                                                  : Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: RSizes.borderRadiusLg),
                                      ElevatedButton(
                                        onPressed: _initiateCheckout,
                                        child: Text('Checkout'),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: dark
                                              ? Colors.blue[700]
                                              : Colors.blue,
                                          foregroundColor: Colors.white,
                                          minimumSize:
                                              Size(double.infinity, 50),
                                        ),
                                      ),
                                      SizedBox(height: RSizes.appBarHeight),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                  ),
                  if (_isRefreshing)
                    Positioned.fill(
                      child: Container(
                        color: Colors.black.withOpacity(0.5),
                        child: Center(
                          child: Lottie.asset(
                            'assets/animations/refresh_animation.json',
                            width: 200,
                            height: 200,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          } else {
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  'My Bag',
                  style: TextStyle(
                    color: dark ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: RSizes.fontSizeLg,
                  ),
                ),
                backgroundColor: dark ? Colors.grey[900] : Colors.white,
                elevation: 0,
              ),
              body: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Your cart is empty',
                      style: TextStyle(fontSize: 18),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 16),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }

  @override
  void dispose() {
    _updateCartItem.close();
    _removeCartItem.close();
    _checkout.close();
    super.dispose();
  }
}

class CartItemWidget extends StatelessWidget {
  final CartItem item;
  final int itemCount;
  final VoidCallback onRemove;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const CartItemWidget({
    Key? key,
    required this.item,
    required this.itemCount,
    required this.onRemove,
    required this.onIncrement,
    required this.onDecrement,
  }) : super(key: key);

  String _formatDate(String dateStr) {
    final date = DateTime.parse(dateStr);
    return DateFormat('MMM dd, yyyy').format(date);
  }

  String _calculateEndDate(String startDateStr, int months) {
    final startDate = DateTime.parse(startDateStr);
    final endDate =
        DateTime(startDate.year, startDate.month + months, startDate.day);
    return DateFormat('MMM dd, yyyy').format(endDate);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = RHelperFunctions.isDarkMode(context);

    // Calculate booking dates
    final startDate = item.itemDetails.bookingPeriod?.availableFrom ?? '';
    final endDate = _calculateEndDate(startDate, itemCount);
    final maxDate = item.itemDetails.bookingPeriod?.availableTo ?? '';

    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  item.image ?? item.itemDetails.image ?? '',
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey[300],
                      child: Icon(Icons.error),
                    );
                  },
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.itemDetails.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: dark ? Colors.white : Colors.black,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '₹${item.price}',
                      style: TextStyle(
                        fontSize: 14,
                        color: dark ? Colors.white70 : Colors.black87,
                      ),
                    ),
                    if (item.duration != null) ...[
                      SizedBox(height: 8),
                    ],
                    if (item.itemDetails.bookingPeriod != null) ...[
                      SizedBox(height: 8),
                      Text(
                        'Available Period:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: dark ? Colors.white : Colors.black,
                        ),
                      ),
                      Text(
                        '${_formatDate(startDate)} - ${_formatDate(maxDate)}',
                        style: TextStyle(
                          color: dark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Your Booking:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: dark ? Colors.white : Colors.black,
                        ),
                      ),
                      Text(
                        '${_formatDate(startDate)} - $endDate',
                        style: TextStyle(
                          color: theme.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '($itemCount ${itemCount == 1 ? 'month' : 'months'})',
                        style: TextStyle(
                          color: dark ? Colors.white70 : Colors.black87,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Duration (Months)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: dark ? Colors.white70 : Colors.black87,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.delete_outline,
                      color: Colors.red,
                    ),
                    onPressed: onRemove,
                  ),
                  IconButton(
                    icon: Icon(Icons.remove),
                    onPressed: onDecrement,
                  ),
                  Text(
                    '$itemCount',
                    style: TextStyle(
                      fontSize: 16,
                      color: dark ? Colors.white : Colors.black,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.add),
                    onPressed: onIncrement,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
