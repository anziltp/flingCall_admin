import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahakar/core/constants/asset_constants.dart';
import 'package:sahakar/feature/Master/AreaReg/Screen/AreaReg.dart';
import 'package:sahakar/feature/Master/DoctorDepartment/screen/DoctorDepartment.dart';
import 'package:sahakar/feature/Master/GenericName/screens/GenericName.dart';
import 'package:sahakar/feature/Master/LocationReg/Screen/LocationReg.dart';
import 'package:sahakar/feature/Master/OpenStock/Screen/OpenStock.dart';
import 'package:sahakar/feature/Master/PatentReg/Screen/PatentReg.dart';
import 'package:sahakar/feature/Master/RackReg/Screens/RackReg.dart';
import 'package:sahakar/feature/Master/ServiceItem/screen/ServiceItem.dart';
import 'package:sahakar/feature/Master/SubCategory/screen/SubCategory.dart';
import 'package:sahakar/feature/Transaction/PuchaseOrder/Screen/purchaseOnline.dart';
import 'package:sahakar/feature/Transaction/PuchaseReturn/Screen/purchaseReturn.dart';
import 'package:sahakar/feature/Transaction/Purchase/Screen/purchase.dart';
import 'package:sahakar/feature/Transaction/PuchaseReport/Screen/PurchaseReport.dart';
import 'package:sahakar/feature/Transaction/PurchaseReturnReport/Screen/purchaseReturnReport.dart';
import 'package:sahakar/feature/Transaction/SaleReportByHSN/Screen/Sale_report_hsn.dart';
import 'package:sahakar/feature/Transaction/SaleReturn/screen/saleReturn.dart';
import 'package:sahakar/feature/Transaction/SaleReturnReport/Screen/saleReturnReport.dart';
import 'package:sahakar/feature/Transaction/SalesPurchaseReport/Screen/Sales_purchase_report.dart';
import 'package:sahakar/feature/Transaction/SalesReport/Screen/SaleReport.dart';
import 'package:sahakar/feature/Transaction/salesRegister/screen/saleRegister.dart';
import 'package:sahakar/feature/account/CostcentreRegistration/screen/CostcentreRegistration.dart';
import 'package:sahakar/feature/account/CustomerRegistration/screen/customerRegistration.dart';
import 'package:sahakar/feature/account/EmployeesRegistration/screen/EmployeesRegistration.dart';
import 'package:sahakar/feature/account/LedgerRegistration/screen/ledgerRegistration.dart';
import 'package:sahakar/feature/account/PaymentEntry/Invoice/screen/Invoice.dart';
import 'package:sahakar/feature/account/PaymentEntry/Payment/screen/Payment.dart';
import 'package:sahakar/feature/account/SupplierRegistration/screen/SupplierRegistration.dart';
import 'package:sahakar/feature/stock/ConsolidateStockposition/screen/consolidateStockPosition.dart';
import 'package:sahakar/feature/stock/ProductManagement/screen/productManagement.dart';
import 'package:sahakar/feature/stock/productMaintenance/screen/productMaintenance.dart';
import 'package:sahakar/feature/stock/stockAdjustment/screen/addition.dart';
import 'package:sahakar/feature/stock/stockAdjustment/screen/subtraction.dart';
import 'package:sahakar/feature/stock/stockLedger/screen/stockLedger.dart';
import 'Home.dart';
import 'feature/Master/CategoryRegistration/Screens/CategoryRegistration.dart';
import 'feature/Master/CompositionReg/CompositionReg.dart';
import 'feature/Master/DiseaseReg/screen/DiseaseReg.dart';
import 'feature/Master/DoctorReg/Screen/DoctorReg.dart';
import 'feature/Master/ManufactureReg/Screen/Manufacture.dart';
import 'feature/Master/PrescriptionReg/Screen/PrescriptionReg.dart';
import 'feature/Master/ProductAlterReg/Screens/ProductAlterReg.dart';
import 'feature/Master/ProductRegist/Screen/ProductRegistration.dart';
import 'feature/Master/TaxScheduleReg/Screen/TaxScheduleReg.dart';
import 'feature/Master/updateHSNCode/Screens/UpdateHsn.dart';
import 'feature/Transaction/PuchaseOrder/Screen/puchaseOrder.dart';
import 'feature/Transaction/categorySaleReport/Screen/categorySaleReport.dart';
import 'package:sahakar/core/common/variables.dart';
import 'theme/palette.dart';

class Dashboard extends ConsumerStatefulWidget {
  const Dashboard({super.key});

  @override
  ConsumerState createState() => _DashboardState();
}

class _DashboardState extends ConsumerState<Dashboard> {
  final TextColorProvider = StateProvider<Color>((ref) => Palette.black);
  final TextColorProvider1 = StateProvider<Color>((ref) => Palette.black);
  final TextColorProvider2 = StateProvider<Color>((ref) => Palette.black);
  final TextColorProvider3 = StateProvider<Color>((ref) => Palette.black);
  final TextColorProvider4 = StateProvider<Color>((ref) => Palette.black);
  final TextColorProvider5 = StateProvider<Color>((ref) => Palette.black);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: h * 0.08,
          color: Palette.sideMenuColor,
          child: Column(
            children: [
              SizedBox(
                height: h * 0.017,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: w * 0.015,
                  ),
                  SizedBox(
                    width: w * 0.5,
                    // height: h*0.06,
                    // color: Colors.red,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        PopupMenuButton<String>(
                          onOpened: () {
                            ref.watch(TextColorProvider1.notifier).state =
                                Palette.primaryColor;
                          },
                          onCanceled: () {
                            ref.watch(TextColorProvider1.notifier).state =
                                Palette.black;
                          },
                          onSelected: (String value) {
                            print('Selected: $value');
                          },
                          offset: Offset(0, h * 0.05),
                          itemBuilder: (BuildContext context) {
                            return [
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ProductRegistration(),
                                      ));
                                },
                                value: 'Product Registration',
                                child: Text(
                                  'Product Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            CategoryRegistration(),
                                      ));
                                },
                                value: 'Category Registration',
                                child: Text(
                                  'Category Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => GenericName(),
                                      ));
                                },
                                value: 'Generic Name Registration',
                                child: Text(
                                  'Generic Name Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ManufactureReg(),
                                      ));
                                },
                                value: 'Manufacture Registration',
                                child: Text(
                                  'Manufacture Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => PatentReg(),
                                      ));
                                },
                                value: 'Patent Registration',
                                child: Text(
                                  'Patent Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => TaxScheduleReg(),
                                      ));
                                },
                                value: 'Tax schedule Registration',
                                child: Text(
                                  'Tax schedule Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LocationReg(),
                                      ));
                                },
                                value: 'Location registration',
                                child: Text(
                                  'Location registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => RackReg(),
                                      ));
                                },
                                value: 'Rack Registration',
                                child: Text(
                                  'Rack Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => OpenStock(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Opening Stock',
                                child: Text(
                                  'Opening Stock',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => AreaReg(),
                                      ));
                                },
                                value: 'Area registration',
                                child: Text(
                                  'Area registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DoctorReg(),
                                      ));
                                },
                                value: 'Doctor Registration',
                                child: Text(
                                  'Doctor Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => UpdateHsn(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Update Hsn code',
                                child: Text(
                                  'Update Hsn code',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SubcategoryReg(),
                                      ));
                                },
                                value: 'Sub category registration',
                                child: Text(
                                  'Sub category registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DiseaseReg(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Disease Registration',
                                child: Text(
                                  'Disease Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => PrescriptionReg(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Prescription Registration',
                                child: Text(
                                  'Prescription Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ProductAlterReg(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Product Alternate registration',
                                child: Text(
                                  'Product Alternate registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => CompositionReg(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Composition Registration',
                                child: Text(
                                  'Composition Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            DoctorDepartment(),
                                      ));
                                },
                                value: 'Doctor Department reg',
                                child: Text(
                                  'Doctor Department reg',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ServiceItem(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Services item registration',
                                child: Text(
                                  'Services item registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ];
                          },
                          child: Text(
                            "Master",
                            style: TextStyle(
                                fontSize: w * 0.009,
                                color: ref.watch(TextColorProvider1),
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        PopupMenuButton<String>(
                          onOpened: () {
                            ref.watch(TextColorProvider2.notifier).state =
                                Palette.primaryColor;
                          },
                          onCanceled: () {
                            ref.watch(TextColorProvider2.notifier).state =
                                Palette.black;
                          },
                          onSelected: (String value) {
                            print('Selected: $value');
                          },
                          position: PopupMenuPosition.under,
                          // offset: Offset(0,h*0.05),
                          itemBuilder: (BuildContext context) {
                            return [
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  //Navigator.push(context, MaterialPageRoute(builder:(context) => Purchase()));
                                },
                                value: 'Sales',
                                child: Text(
                                  'Sales',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Purchase()));
                                },
                                height: h * 0.05,
                                value: 'Purchase ',
                                child: Text(
                                  'Purchase ',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => SaleReturn()));
                                },
                                value: 'Sales Return',
                                child: Text(
                                  'Sales Return ',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              PurchaseReturn()));
                                },
                                value: 'Purchase Return',
                                child: Text(
                                  'Purchase Return',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Purchase Order',
                                child: PopupMenuButton(
                                  offset: Offset(h * 0.17, 0),
                                  itemBuilder: (BuildContext context) {
                                    return [
                                      PopupMenuItem(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    PurchaseOrder(),
                                              ));
                                        },
                                        height: h * 0.05,
                                        value: 'Purchase order',
                                        child: Text(
                                          'Purchase order',
                                          style: TextStyle(
                                              fontSize: w * 0.01,
                                              color: Palette.black,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      PopupMenuItem(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    PurchaseOnline(),
                                              ));
                                        },
                                        height: h * 0.05,
                                        value: 'Purchase Online',
                                        child: Text(
                                          'Purchase Online',
                                          style: TextStyle(
                                              fontSize: w * 0.01,
                                              color: Palette.black,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ];
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Purchase Order',
                                        style: TextStyle(
                                            fontSize: w * 0.01,
                                            color: Palette.black,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Icon(Icons.arrow_right),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              PurchaseReport()));
                                },
                                value: 'Purchase Report',
                                child: Text(
                                  'Purchase Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      fontWeight: FontWeight.bold,
                                      color: Palette.black),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              PurchaseReturnReport()));
                                },
                                value: 'Purchase Return Report',
                                child: Text(
                                  'Purchase Return Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => SaleReport()));
                                },
                                value: 'Sales Report',
                                child: Text(
                                  'Sales Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              SaleReturnReport()));
                                },
                                value: 'Sale Return Report',
                                child: Text(
                                  'Sale Return Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              SaleRegister()));
                                },
                                value: 'Sales Register',
                                child: Text(
                                  'Sales Register',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(builder:(context) => SalesPurchaseReport()));
                                },
                                value: 'Sales/Purchase Report',
                                child: Text(
                                  'Sales/Purchase Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  //Navigator.push(context, MaterialPageRoute(builder:(context) => Purchase()));
                                },
                                value: 'Sales/return report',
                                child: Text(
                                  'Sales/return report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(builder:(context) => SaleReportHsn()));
                                },
                                value: 'Sales Report HSN',
                                child: Text(
                                  'Sales Report HSN',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              CategorySaleReport()));
                                },
                                value: 'Category sale report',
                                child: Text(
                                  'Category sale report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  //Navigator.push(context, MaterialPageRoute(builder:(context) => Purchase()));
                                },
                                value: 'Gst Report',
                                child: Text(
                                  'Gst Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  //Navigator.push(context, MaterialPageRoute(builder:(context) => Purchase()));
                                },
                                height: h * 0.05,
                                value: 'Drug Register',
                                child: Text(
                                  'Drug Register',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  //Navigator.push(context, MaterialPageRoute(builder:(context) => Purchase()));
                                },
                                height: h * 0.05,
                                value: 'Sales Reminder report',
                                child: Text(
                                  'Sales Reminder report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  //Navigator.push(context, MaterialPageRoute(builder:(context) => Purchase()));
                                },
                                value: 'Damage Entry',
                                child: Text(
                                  'Damage Entry',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                onTap: () {
                                  //Navigator.push(context, MaterialPageRoute(builder:(context) => Purchase()));
                                },
                                value: 'Our patient billing',
                                child: Text(
                                  'Our patient billing',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  //Navigator.push(context, MaterialPageRoute(builder:(context) => Purchase()));
                                },
                                height: h * 0.05,
                                value: 'B2B sales Report',
                                child: Text(
                                  'B2B sales Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ];
                          },
                          child: Text(
                            "Transaction",
                            style: TextStyle(
                                fontSize: w * 0.009,
                                color: ref.watch(TextColorProvider2),
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        PopupMenuButton<String>(
                          onSelected: (String value) {},
                          onOpened: () {
                            ref.watch(TextColorProvider3.notifier).state =
                                Palette.primaryColor;
                          },
                          onCanceled: () {
                            ref.watch(TextColorProvider3.notifier).state =
                                Palette.black;
                          },
                          offset: Offset(0, h * 0.05),
                          itemBuilder: (BuildContext context) {
                            return [
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Stock Adjustment',
                                child: PopupMenuButton(
                                  offset: Offset(h * 0.17, 0),
                                  itemBuilder: (BuildContext context) {
                                    return [
                                      PopupMenuItem(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    AdditionScreen(),
                                              ));
                                        },
                                        height: h * 0.05,
                                        value: 'Addition',
                                        child: Text(
                                          'Addition',
                                          style: TextStyle(
                                              fontSize: w * 0.01,
                                              color: Palette.black,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      PopupMenuItem(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    SubtractionScreen(),
                                              ));
                                        },
                                        height: h * 0.05,
                                        value: 'Subtraction',
                                        child: Text(
                                          'Subtraction',
                                          style: TextStyle(
                                              fontSize: w * 0.01,
                                              color: Palette.black,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ];
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Stock Adjustment',
                                        style: TextStyle(
                                            fontSize: w * 0.01,
                                            color: Palette.black,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Icon(Icons.arrow_right),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ProductmaintenanceScreen(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Product Maintenance',
                                child: Text(
                                  'Product Maintenance',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Stock Adjustment Report',
                                child: Text(
                                  'Stock Adjustment Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            StockledgerScreen(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Stock Ledger',
                                child: Text(
                                  'Stock Ledger',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ConsolidatestockpositionScreen(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Consolidate Stock position',
                                child: Text(
                                  'Consolidate Stock position',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ProductmanagementScreen(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Product management',
                                child: Text(
                                  'Product management',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ];
                          },
                          child: Text(
                            "Stock",
                            style: TextStyle(
                                fontSize: w * 0.009,
                                color: ref.watch(TextColorProvider3),
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        PopupMenuButton<String>(
                          onOpened: () {
                            ref.watch(TextColorProvider4.notifier).state =
                                Palette.primaryColor;
                          },
                          onCanceled: () {
                            ref.watch(TextColorProvider4.notifier).state =
                                Palette.black;
                          },
                          onSelected: (String value) {
                            print('Selected: $value');
                          },
                          offset: Offset(0, h * 0.05),
                          itemBuilder: (context) {
                            return [
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Group Registration',
                                child: Text(
                                  'Group Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            LedgerRegistrationScreen(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Ledger Registration',
                                child: Text(
                                  'Ledger Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            CustomerRegistrationScreen(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Customer Registration',
                                child: Text(
                                  'Customer Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            SupplierRegistrationScreen(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Supplier Registration',
                                child: Text(
                                  'Supplier Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            EmployeesRegistrationScreen(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Employees Registration',
                                child: Text(
                                  'Employees Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            CostCentreRegistrationScreen(),
                                      ));
                                },
                                height: h * 0.05,
                                value: 'Cost Centre Registration',
                                child: Text(
                                  'Cost Centre Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Payment Entry',
                                child: PopupMenuButton(
                                  offset: Offset(h * 0.1, 0),
                                  itemBuilder: (BuildContext context) {
                                    return [
                                      PopupMenuItem(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    InvoiceScreen(),
                                              ));
                                        },
                                        height: h * 0.05,
                                        value: 'Invoice',
                                        child: Text(
                                          'Invoice',
                                          style: TextStyle(
                                              fontSize: w * 0.01,
                                              color: Palette.black,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      PopupMenuItem(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    PaymentScreen(),
                                              ));
                                        },
                                        height: h * 0.05,
                                        value: 'Payment',
                                        child: Text(
                                          'Payment',
                                          style: TextStyle(
                                              fontSize: w * 0.01,
                                              color: Palette.black,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ];
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Payment Entry',
                                        style: TextStyle(
                                            fontSize: w * 0.01,
                                            color: Palette.black,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Icon(Icons.arrow_right),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Journal Entry',
                                child: Text(
                                  'Journal Entry',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Receipt Entry',
                                child: Text(
                                  'Receipt Entry',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Hold cr',
                                child: Text(
                                  'Hold cr',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Hold Dr',
                                child: Text(
                                  'Hold Dr',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Acc Note Report',
                                child: Text(
                                  'Acc Note Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Ledger Report',
                                child: Text(
                                  'Ledger Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Group Report',
                                child: Text(
                                  'Group Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Voucher List',
                                child: Text(
                                  'Voucher List',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Trail Balance',
                                child: Text(
                                  'Trail Balance',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Group List',
                                child: Text(
                                  'Group List',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Advance Payment Report',
                                child: Text(
                                  'Advance Payment Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Day Close Report',
                                child: Text(
                                  'Day Close Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Debit Note',
                                child: Text(
                                  'Debit Note',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Profit and Loss Account',
                                child: Text(
                                  'Profit and Loss Account',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Balance Sheet',
                                child: Text(
                                  'Balance Sheet',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Patient Registration',
                                child: Text(
                                  'Patient Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Day Book',
                                child: Text(
                                  'Patient Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ];
                          },
                          child: Text(
                            "Account",
                            style: TextStyle(
                                fontSize: w * 0.009,
                                color: ref.watch(TextColorProvider4),
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        PopupMenuButton<String>(
                          onOpened: () {
                            ref.watch(TextColorProvider5.notifier).state =
                                Palette.primaryColor;
                          },
                          onCanceled: () {
                            ref.watch(TextColorProvider5.notifier).state =
                                Palette.black;
                          },
                          onSelected: (String value) {
                            print('Selected: $value');
                            Navigator.pop(context);
                          },
                          offset: Offset(h * 0.25, h * 0.05),
                          itemBuilder: (context) {
                            return [
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Supplier List',
                                child: Text(
                                  'Supplier List',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Patient Registration',
                                child: Text(
                                  'Patient Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Patient List',
                                child: Text(
                                  'Patient List',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Doctor List',
                                child: Text(
                                  'Doctor List',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Expiry List',
                                child: Text(
                                  'Expiry List',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Product List',
                                child: PopupMenuButton(
                                  offset: Offset(h * 0.1, 0),
                                  itemBuilder: (BuildContext context) {
                                    return [
                                      PopupMenuItem(
                                        height: h * 0.05,
                                        value: 'Addition',
                                        child: Text(
                                          'Addition',
                                          style: TextStyle(
                                              fontSize: w * 0.01,
                                              color: Palette.black,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      PopupMenuItem(
                                        height: h * 0.05,
                                        value: 'Subtraction',
                                        child: Text(
                                          'Subtraction',
                                          style: TextStyle(
                                              fontSize: w * 0.01,
                                              color: Palette.black,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ];
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Product List',
                                        style: TextStyle(
                                            fontSize: w * 0.01,
                                            color: Palette.black,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Icon(Icons.navigate_next),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Stock List',
                                child: Text(
                                  'Stock List',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'P and L Statement',
                                child: Text(
                                  'P and L Statement',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Pending Purchase Order',
                                child: Text(
                                  'Pending Purchase Order',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Supplier product List',
                                child: Text(
                                  'Supplier product List',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'User Bill Count Report',
                                child: Text(
                                  'User Bill Count Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Daily Report',
                                child: Text(
                                  'Daily Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Op Report',
                                child: Text(
                                  'Op Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ];
                          },
                          child: Text(
                            "Record list",
                            style: TextStyle(
                                fontSize: w * 0.009,
                                color: ref.watch(TextColorProvider5),
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        PopupMenuButton<String>(
                          onOpened: () {
                            ref.watch(TextColorProvider.notifier).state =
                                Palette.primaryColor;
                          },
                          onCanceled: () {
                            ref.watch(TextColorProvider.notifier).state =
                                Palette.black;
                          },
                          onSelected: (String value) {},
                          offset: Offset(h * 0.2, h * 0.05),
                          itemBuilder: (BuildContext context) {
                            return [
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'User Registration',
                                child: Text(
                                  'User Registration',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'User Role',
                                child: Text(
                                  'User Role',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Company',
                                child: Text(
                                  'Company',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Branch',
                                child: Text(
                                  'Branch',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Creative Company',
                                child: Text(
                                  'Creative Company',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Print Design',
                                child: Text(
                                  'Print Design',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'General Settings',
                                child: Text(
                                  'General Settings',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'DB Update',
                                child: Text(
                                  'DB Update',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Fanatical Year',
                                child: Text(
                                  'Fanatical Year',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              PopupMenuItem(
                                height: h * 0.05,
                                value: 'Update Software',
                                child: Text(
                                  'Daily Report',
                                  style: TextStyle(
                                      fontSize: w * 0.01,
                                      color: Palette.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ];
                          },
                          child: Text(
                            "Settings",
                            style: TextStyle(
                                fontSize: w * 0.009,
                                color: ref.watch(TextColorProvider),
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        // Text(
                        //   "Help",
                        //   style: TextStyle(
                        //       fontSize: w * 0.008,
                        //       color: Palette.black,
                        //       fontWeight: FontWeight.w700),
                        // ),
                      ],
                    ),
                  ),
                  Spacer(),
                  CircleAvatar(
                    backgroundColor: Palette.white,
                    // backgroundImage:AssetImage(AssetConstants.profile),
                    radius: w * 0.013,
                    child: Image.asset(AssetConstants.profile),
                  ),
                  SizedBox(
                    width: w * 0.01,
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: w * 0.007, right: w * 0.02),
                    child: Text(
                      "Emily Willson",
                      style: TextStyle(
                        fontSize: w * 0.008,
                        color: Palette.black,
                        // fontWeight: FontWeight.w600
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
