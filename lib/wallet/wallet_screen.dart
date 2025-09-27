import 'package:flutter/material.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/Customer/models/payment_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lottie/lottie.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:hill_quest/Customer/features/authentication/screens/CartScreen/atom_pay_helper.dart';
import 'package:hill_quest/Customer/features/authentication/screens/CartScreen/atom_pay_webview.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  _WalletScreenState createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final TextEditingController _amountController = TextEditingController();
  String? email;
  String? phone;
  String? name;
  late WebViewController _webViewController;

  final String login = "317157";
  final String password = 'Test@123';
  final String prodid = 'NSE';
  final String requestHashKey = 'KEY1234567234';
  final String responseHashKey = 'KEYRESP123657234';
  final String requestEncryptionKey = 'A4476C2062FFA58980DC8F79EB6A799E';
  final String responseDecryptionKey = '75AEF0FA1B94B3C10D4F5B268F757F11';
  final String clientcode = "NAVIN";
  final String txncurr = "INR";
  final String mccCode = "5499";
  final String merchType = "R";
  final String mode = "uat";

  List<Map<String, dynamic>> transactions = [];
  String? accessToken;
  double walletBalance = 0.0;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    print("WalletScreen: initState called");
    _loadUserDataAndFetchTransactions();
    _initializeWebView();
  }

  Future<void> _loadUserDataAndFetchTransactions() async {
    print("WalletScreen: _loadUserDataAndFetchTransactions started");
    await _loadUserData();
    await _fetchTransactions();
    setState(() {
      isLoading = false;
    });
    print("WalletScreen: _loadUserDataAndFetchTransactions completed");
  }

  Future<void> _loadUserData() async {
    print("WalletScreen: _loadUserData started");
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      email = prefs.getString('user_email');
      phone = prefs.getString('user_phone_number');
      name = prefs.getString('user_name');
      accessToken = prefs.getString('access_token');
    });
    print("WalletScreen: _loadUserData completed");
    print("WalletScreen: Access Token: $accessToken");
  }

  Future<void> _fetchTransactions() async {
    print("WalletScreen: _fetchTransactions started");
    if (accessToken == null) {
      print('WalletScreen: Access token is null');
      return;
    }

    try {
      print("WalletScreen: Sending API request");
      final response = await http.get(
        Uri.parse('https://adocities.com/api/v1/transactions'),
        headers: {'Authorization': 'Bearer $accessToken'},
      );

      print(
          "WalletScreen: API response received. Status code: ${response.statusCode}");
      print("WalletScreen: Response body: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print("WalletScreen: Decoded data: $data");
        setState(() {
          transactions = List<Map<String, dynamic>>.from(data['transactions']);
          print("WalletScreen: Transactions: $transactions");
          if (transactions.isNotEmpty) {
            walletBalance = double.parse(transactions[0]['total_balance']);
            print("WalletScreen: Wallet balance: $walletBalance");
          }
        });
      } else {
        print(
            'WalletScreen: Failed to fetch transactions: ${response.statusCode}');
        // You might want to show an error message to the user here
      }
    } catch (e) {
      print('WalletScreen: Error fetching transactions: $e');
      // You might want to show an error message to the user here
    }
    print("WalletScreen: _fetchTransactions completed");
  }

  void _initializeWebView() {
    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (String url) {
            // Handle page finished loading
          },
        ),
      )
      ..loadRequest(Uri.parse('about:blank'));
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _initAtomPayment() async {
    setState(() {
      // _isWebViewLoading = true;
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Center(
          child: Lottie.asset(
            'assets/Animation - 1724737486522.json',
            width: 200,
            height: 200,
          ),
        );
      },
    );

    final txnid = 'txn_${DateTime.now().millisecondsSinceEpoch}';
    final amount = _amountController.text;

    var payDetails = {
      'login': login,
      'password': password,
      'prodid': prodid,
      'custFirstName': name ?? '',
      'custLastName': '',
      'amount': amount,
      'mobile': phone ?? '',
      'address': '',
      'email': email ?? '',
      'txnid': txnid,
      'custacc': '',
      'requestHashKey': requestHashKey,
      'responseHashKey': responseHashKey,
      'requestencryptionKey': requestEncryptionKey,
      'responseencypritonKey': responseDecryptionKey,
      'clientcode': clientcode,
      'txncurr': txncurr,
      'mccCode': mccCode,
      'merchType': merchType,
      'returnUrl': "https://pgtest.atomtech.in/mobilesdk/param",
      'mode': mode,
    };

    String jsonPayLoadData = getRequestJsonData(payDetails);
    _getEncryptedPayUrl(jsonPayLoadData);
  }

  void _getEncryptedPayUrl(String reqJsonData) async {
    const platform = MethodChannel('flutter.dev/NDPSAESLibrary');
    try {
      final String result = await platform.invokeMethod('NDPSAESInit', {
        'AES_Method': 'encrypt',
        'text': reqJsonData,
        'encKey': requestEncryptionKey
      });
      String authEncryptedString = result.toString();
      _getAtomTokenId(authEncryptedString);
    } on PlatformException catch (e) {
      print("Failed to get encryption string: '${e.message}'.");
    }
  }

  void _getAtomTokenId(String authEncryptedString) async {
    var request = http.Request(
        'POST', Uri.parse("https://caller.atomtech.in/ots/aipay/auth"));
    request.bodyFields = {'encData': authEncryptedString, 'merchId': login};

    http.StreamedResponse response = await request.send();
    if (response.statusCode == 200) {
      var authApiResponse = await response.stream.bytesToString();
      final split = authApiResponse.trim().split('&');
      final Map<int, String> values = {
        for (int i = 0; i < split.length; i++) i: split[i]
      };
      final splitTwo = values[1]!.split('=');
      if (splitTwo[0] == 'encData') {
        const platform = MethodChannel('flutter.dev/NDPSAESLibrary');
        try {
          final String result = await platform.invokeMethod('NDPSAESInit', {
            'AES_Method': 'decrypt',
            'text': splitTwo[1].toString(),
            'encKey': responseDecryptionKey
          });
          print(result.toString());
          var respJsonStr = result.toString();
          Map<String, dynamic> jsonInput = jsonDecode(respJsonStr);
          if (jsonInput["responseDetails"]["txnStatusCode"] == 'OTS0000') {
            final atomTokenId = jsonInput["atomTokenId"].toString();
            print("atomTokenId: $atomTokenId");
            final String payDetails =
                '{"atomTokenId" : "$atomTokenId","merchId": "$login","emailId": "$email","mobileNumber":"$phone", "returnUrl":"https://pgtest.atomtech.in/mobilesdk/param"}';
            _openAtomPayWebView(payDetails);
          } else {
            print("Problem in auth API response");
          }
        } on PlatformException catch (e) {
          print("Failed to decrypt: '${e.message}'.");
        }
      }
    }
  }

  void _openAtomPayWebView(String payDetails) {
    Navigator.of(context).pop(); // Dismiss the loading dialog
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AtomPayWebView(
          mode: mode,
          payDetails: payDetails,
          responseHashKey: responseHashKey,
          responseDecryptionKey: responseDecryptionKey,
          webViewController: _webViewController,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    print("WalletScreen: build method called");
    final dark = RHelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Wallet',
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: dark ? Colors.white : Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    _buildWalletBalanceSection(dark),
                    const SizedBox(height: 16),
                    _buildAddMoneySection(dark),
                    const SizedBox(height: 16),
                    Text('Payment History',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: dark ? Colors.white : Colors.black)),
                    const SizedBox(height: 8),
                    _buildTransactionList(dark),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildWalletBalanceSection(bool dark) {
    print("WalletScreen: _buildWalletBalanceSection called");
    return Card(
      color: dark ? Colors.grey[800] : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('₹${walletBalance.toStringAsFixed(2)}',
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: dark ? Colors.white : Colors.black)),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child:
                      const Text('INR', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
            Text('Wallet Balance',
                style: TextStyle(
                    color: dark ? Colors.grey[400] : Colors.grey[600])),
          ],
        ),
      ),
    );
  }

  Widget _buildAddMoneySection(bool dark) {
    return Card(
      color: dark ? Colors.grey[800] : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Enter Amount',
                prefixText: '₹',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                _buildAmountButton(dark, 100),
                _buildAmountButton(dark, 200),
                _buildAmountButton(dark, 500),
                _buildAmountButton(
                  dark,
                  2000,
                ),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Add Money'),
              onPressed: _initAtomPayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountButton(bool dark, int amount, {bool isMaximum = false}) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _amountController.text = amount.toString();
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: dark ? Colors.grey[700] : Colors.grey[200],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      child: Text(
        isMaximum ? '₹$amount (Maximum)' : '₹$amount',
        style: TextStyle(color: dark ? Colors.white : Colors.black),
      ),
    );
  }

  Widget _buildTransactionList(bool dark) {
    print("WalletScreen: _buildTransactionList called");
    print("WalletScreen: Number of transactions: ${transactions.length}");

    if (transactions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.account_balance_wallet,
              size: 80,
              color: dark ? Colors.grey[400] : Colors.grey[600],
            ),
            SizedBox(height: 16),
            Text(
              "No transactions yet!",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: dark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Start doing business to see your payments here.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: dark ? Colors.grey[400] : Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        print("WalletScreen: Building transaction item: $transaction");
        final isDebit = transaction['credit_source'] == 'Debit';
        final amount = double.parse(transaction['amount']);
        final date = DateTime.parse(transaction['transaction_date']);

        return ListTile(
          leading: Icon(
            isDebit ? Icons.remove_circle : Icons.add_circle,
            color: isDebit ? Colors.red : Colors.green,
          ),
          subtitle: Text(
            '${date.day}/${date.month}/${date.year}',
            style: TextStyle(color: dark ? Colors.grey[400] : Colors.grey[600]),
          ),
          title: Text(
            transaction['narration'],
            style: TextStyle(
              color: dark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
          trailing: Text(
            '${isDebit ? '-' : '+'}₹${amount.toStringAsFixed(2)}',
            style: TextStyle(
              color: isDebit ? Colors.red : Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
    );
  }
}
