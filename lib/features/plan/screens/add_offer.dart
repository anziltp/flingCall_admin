import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/commens/palette.dart';
import '../../../main.dart';
import '../../../models/offer_model.dart';
import '../controller/offer_controller.dart';

class AddOffer extends ConsumerStatefulWidget {
  const AddOffer({super.key});

  @override
  ConsumerState<AddOffer> createState() => _AddOfferState();
}

class _AddOfferState extends ConsumerState<AddOffer> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController coinController = TextEditingController();

  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now().add(const Duration(days: 7));

  final formKey = GlobalKey<FormState>();

  final targetCustomerAppProvider =
      StateProvider<String>((ref) => "Koottukaari");
  final targetPlatformProvider = StateProvider<String>((ref) => "Both");

  @override
  Widget build(BuildContext context) {
    final bool isMobile = width < 900;
    final TextStyle titleStyle = TextStyle(
      fontSize: isMobile ? 18 : width * 0.012,
      fontWeight: FontWeight.bold,
      color: Palette.primaryColor,
    );

    Widget responsiveRadio(String label, String value, StateProvider provider) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio(
            value: value,
            groupValue: ref.watch(provider),
            onChanged: (v) {
              ref.read(provider.notifier).state = v!;
            },
          ),
          Text(label, style: TextStyle(fontSize: isMobile ? 14 : width * 0.01)),
        ],
      );
    }

    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? width * 0.05 : width * 0.1,
            vertical: height * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Add Offer",
                style: TextStyle(
                  fontSize: isMobile ? 24 : width * 0.02,
                  fontWeight: FontWeight.bold,
                  color: Palette.primaryColor,
                ),
              ),
              SizedBox(height: height * 0.04),
              Wrap(
                spacing: 20,
                runSpacing: 20,
                children: [
                  SizedBox(
                    width: isMobile ? width * 0.9 : width * 0.35,
                    child: TextFormField(
                      controller: titleController,
                      validator: (value) =>
                          value!.isEmpty ? "Enter Offer Title" : null,
                      decoration: InputDecoration(
                        labelText: "Title",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: isMobile ? width * 0.9 : width * 0.35,
                    child: TextFormField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: (value) =>
                          value!.isEmpty ? "Enter Amount" : null,
                      decoration: InputDecoration(
                        labelText: "Amount",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: isMobile ? width * 0.9 : width * 0.35,
                    child: TextFormField(
                      controller: coinController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: (value) => value!.isEmpty ? "Enter Coin" : null,
                      decoration: InputDecoration(
                        labelText: "Coin",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.03),
              Wrap(
                spacing: 20,
                runSpacing: 20,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Start Date",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: height * 0.01),
                      InkWell(
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: startDate,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (date != null) {
                            setState(() {
                              startDate = date;
                            });
                          }
                        },
                        child: Container(
                          width: isMobile ? width * 0.42 : 200,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(DateFormat('dd-MM-yyyy').format(startDate)),
                              const Icon(Icons.calendar_today, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("End Date",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: height * 0.01),
                      InkWell(
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: endDate,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (date != null) {
                            setState(() {
                              endDate = date;
                            });
                          }
                        },
                        child: Container(
                          width: isMobile ? width * 0.42 : 200,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(DateFormat('dd-MM-yyyy').format(endDate)),
                              const Icon(Icons.calendar_today, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: height * 0.04),
              Text("Customer App", style: titleStyle),
              Wrap(
                spacing: 15,
                runSpacing: 10,
                children: [
                  responsiveRadio(
                      "Koottukaari", "Koottukaari", targetCustomerAppProvider),
                  responsiveRadio(
                      "CoolTalk", "CoolTalk", targetCustomerAppProvider),
                  responsiveRadio(
                      "TimePass", "TimePass", targetCustomerAppProvider),
                  responsiveRadio("Both", "Both", targetCustomerAppProvider),
                ],
              ),
              SizedBox(height: height * 0.03),
              Text("Platform", style: titleStyle),
              Wrap(
                spacing: 15,
                runSpacing: 10,
                children: [
                  responsiveRadio(
                      "Android", "Android", targetPlatformProvider),
                  responsiveRadio("iOS", "iOS", targetPlatformProvider),
                  responsiveRadio("Both", "Both", targetPlatformProvider),
                ],
              ),
              SizedBox(height: height * 0.06),
              Center(
                child: Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  alignment: WrapAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        side: const BorderSide(color: Palette.red),
                        minimumSize:
                            Size(isMobile ? width * 0.4 : 150, height * 0.06),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: _clearFields,
                      child: const Text(
                        "Clear",
                        style: TextStyle(
                            color: Palette.red, fontWeight: FontWeight.bold),
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Palette.primaryColor,
                        minimumSize:
                            Size(isMobile ? width * 0.4 : 150, height * 0.06),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          OfferModel offer = OfferModel(
                            title: titleController.text,
                            createdate: DateTime.now(),
                            delete: false,
                            amount: double.parse(amountController.text),
                            coin: double.parse(coinController.text),
                            enddate: endDate,
                            startdate: startDate,
                            refernce: FirebaseFirestore.instance
                                .collection('offer')
                                .doc(),
                            topic: {
                              "app": ref.read(targetCustomerAppProvider),
                              "platform": ref.read(targetPlatformProvider),
                            },
                          );
                          ref
                              .read(offerControllerProvider.notifier)
                              .addOffer(context: context, offerData: offer);

                          _clearFields();
                          Navigator.pop(context);
                        }
                      },
                      child: const Text(
                        "Save Offer",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.05),
            ],
          ),
        ),
      ),
    );
  }

  void _clearFields() {
    titleController.clear();
    amountController.clear();
    coinController.clear();
    setState(() {
      startDate = DateTime.now();
      endDate = DateTime.now().add(const Duration(days: 7));
    });
    ref.read(targetCustomerAppProvider.notifier).state = "Koottukaari";
    ref.read(targetPlatformProvider.notifier).state = "Both";
  }

  TextStyle _titleStyle() => TextStyle(
        fontSize: width * 0.012,
        fontWeight: FontWeight.bold,
        color: Palette.primaryColor,
      );

  Widget _radio(
    WidgetRef ref,
    StateProvider provider,
    String label,
    String value,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio(
          value: value,
          groupValue: ref.watch(provider),
          onChanged: (v) {
            ref.read(provider.notifier).state = v!;
          },
        ),
        Text(label),
      ],
    );
  }
}
