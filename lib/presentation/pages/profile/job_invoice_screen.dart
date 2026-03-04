import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:lock_smith_car_service/presentation/controllers/%20profile/invoice_controller.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_image_container.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_style.dart';

import 'package:pdf/pdf.dart'; // for PageFormat, PdfColors
import 'package:pdf/widgets.dart' as pw; // for pw.Document, pw.Text, etc.

class JobInvoiceScreen extends StatefulWidget {
  const JobInvoiceScreen({super.key});

  @override
  State<JobInvoiceScreen> createState() => _JobInvoiceScreenState();
}

class _JobInvoiceScreenState extends State<JobInvoiceScreen> {
  late final invoiceController;
  String? jobId;

  double _subWithoutVat(double machanicTotal, double machanicVat) {
    return machanicTotal - machanicVat;
  }

  @override
  void initState() {
    super.initState();
    invoiceController = Get.find<InvoiceController>();
    final args = Get.arguments;
    if (args != null && args is String && args.isNotEmpty) {
      jobId = args;
      invoiceController.getSingleInvoice(jobId!);
    } else {
      debugPrint('❌ Invalid or missing invoice ID: $args');
    }
  }

  //---download the pdf
  Future<void> _downloadPdf() async {
    final data = invoiceController.invoiceData;
    if (data == null) return;

    final receiver = data.receiver;
    final job = data.job;

    // Load Roboto font
    final ttf = await rootBundle.load('assets/fonts/roboto_regular.ttf');
    final robotoFont = pw.Font.ttf(ttf);

    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        // pageFormat: pw.PageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            // Header
            pw.Text(
              "INVOICE",
              style: pw.TextStyle(
                font: robotoFont,
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 16),

            // Sender Info
            pw.Text(
              "From: ${receiver?.traderName ?? '—'}",
              style: pw.TextStyle(font: robotoFont, fontSize: 12),
            ),
            pw.Text(
              "Name: ${receiver?.firstName ?? ''} ${receiver?.lastName ?? ''}",
              style: pw.TextStyle(font: robotoFont, fontSize: 12),
            ),
            pw.Text(
              "Address: ${receiver?.addressLine1 ?? ''}, ${receiver?.country ?? ''}, ${receiver?.location ?? ''}",
              style: pw.TextStyle(font: robotoFont, fontSize: 12),
            ),
            pw.SizedBox(height: 16),

            // Invoice Details
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  "DATE: ${data.createdAt != null ? "${data.createdAt!.day.toString().padLeft(2, '0')}.${data.createdAt!.month.toString().padLeft(2, '0')}.${data.createdAt!.year}" : '—'}",
                  style: pw.TextStyle(font: robotoFont, fontSize: 12),
                ),
                pw.Text(
                  "INVOICE NO: TK${data.transactionId}",
                  style: pw.TextStyle(font: robotoFont, fontSize: 12),
                ),
                pw.Text(
                  "STATUS: ${data.status.toUpperCase()}",
                  style: pw.TextStyle(font: robotoFont, fontSize: 12),
                ),
              ],
            ),
            pw.SizedBox(height: 24),

            // Job Table Header
            pw.Container(
              color: PdfColors.grey300,
              padding: const pw.EdgeInsets.symmetric(
                vertical: 6,
                horizontal: 8,
              ),
              child: pw.Row(
                children: [
                  pw.Expanded(
                    flex: 3,
                    child: pw.Text(
                      "JOB TYPE",
                      style: pw.TextStyle(
                        font: robotoFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                  pw.Expanded(
                    flex: 2,
                    child: pw.Text(
                      "VRN",
                      style: pw.TextStyle(
                        font: robotoFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                  pw.Expanded(
                    flex: 2,
                    child: pw.Text(
                      "MODEL",
                      style: pw.TextStyle(
                        font: robotoFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                  pw.Expanded(
                    flex: 2,
                    child: pw.Text(
                      "TOTAL (£)",
                      textAlign: pw.TextAlign.right,
                      style: pw.TextStyle(
                        font: robotoFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Job Table Row
            pw.Container(
              padding: const pw.EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 8,
              ),
              child: pw.Row(
                children: [
                  pw.Expanded(
                    flex: 3,
                    child: pw.Text(
                      job?.jobType ?? "—",
                      style: pw.TextStyle(font: robotoFont),
                    ),
                  ),
                  pw.Expanded(
                    flex: 2,
                    child: pw.Text(
                      job?.vrn ?? "—",
                      style: pw.TextStyle(font: robotoFont),
                    ),
                  ),
                  pw.Expanded(
                    flex: 2,
                    child: pw.Text(
                      job?.model ?? "—",
                      style: pw.TextStyle(font: robotoFont),
                    ),
                  ),
                  pw.Expanded(
                    flex: 2,
                    child: pw.Text(
                      "£${data.mechanicTotal.toStringAsFixed(2)}",
                      textAlign: pw.TextAlign.right,
                      style: pw.TextStyle(font: robotoFont),
                    ),
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 24),

            // Pricing Summary
            pw.Container(
              padding: const pw.EdgeInsets.all(12),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400),
              ),
              child: pw.Column(
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        "Subtotal without VAT",
                        style: pw.TextStyle(font: robotoFont),
                      ),
                      pw.Text(
                        "£${(data.mechanicTotal - data.mechanicVat).toStringAsFixed(2)}",
                        style: pw.TextStyle(font: robotoFont),
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 6),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        "VAT ${receiver?.vatRate ?? 0}% of 100",
                        style: pw.TextStyle(font: robotoFont),
                      ),
                      pw.Text(
                        "£${data.mechanicVat.toStringAsFixed(2)}",
                        style: pw.TextStyle(font: robotoFont),
                      ),
                    ],
                  ),
                  pw.Divider(),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        "TOTAL AMOUNT DUE",
                        style: pw.TextStyle(
                          font: robotoFont,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        "£${data.mechanicTotal.toStringAsFixed(2)}",
                        style: pw.TextStyle(
                          font: robotoFont,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    // Save to Downloads folder
    final downloadsDir = Directory('/storage/emulated/0/Download');
    if (!downloadsDir.existsSync()) downloadsDir.createSync(recursive: true);

    final file = File("${downloadsDir.path}/invoice_${data.transactionId}.pdf");
    await file.writeAsBytes(await pdf.save());

    Get.snackbar(
      "Success",
      "Invoice saved to Downloads folder",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Invoice", style: AppTextStyle.sub_h2_20()),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: GetBuilder<InvoiceController>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(
              child: SpinKitWave(color: AppColors.red500, size: 20),
            );
          }

          if (controller.errorMessage != null) {
            return Center(child: Text(controller.errorMessage ?? ""));
          }

          final data = controller.invoiceData;
          final receiver = data?.receiver;
          final job = data?.job;

          if (data == null) {
            return const Center(child: Text("No invoice data found."));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ======================== Header Section ========================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "FROM",
                        style: AppTextStyle.body_3_12(
                          color: AppColors.black400,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        receiver?.traderName ?? "—",
                        style: AppTextStyle.sub_h4_16(
                          color: AppColors.black500,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${receiver?.firstName ?? ''} ${receiver?.lastName ?? ''}"
                            .trim(),
                        style: AppTextStyle.body_2_14(
                          color: AppColors.black500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "${receiver?.addressLine1 ?? ''}, ${receiver?.country ?? ''}, ${receiver?.location ?? ''}",
                        style: AppTextStyle.body_2_14(
                          color: AppColors.black400,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                /// ======================== Logo & Invoice Details ========================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Logo
                    CustomCachedImage(
                      width: 100,
                      height: 60,
                      imageUrl: "assets/gifs/key.gif",
                    ),

                    // Invoice Details
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildInfoRow(
                              "DATE",
                              data.createdAt != null
                                  ? "${data.createdAt!.day.toString().padLeft(2, '0')}.${data.createdAt!.month.toString().padLeft(2, '0')}.${data.createdAt!.year}"
                                  : "—",
                            ),
                            const SizedBox(height: 6),
                            _buildInfoRow(
                              "INVOICE NO",
                              "TK${data.transactionId}",
                            ),
                            const SizedBox(height: 6),
                            _buildInfoRow("STATUS", data.status.toUpperCase()),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                /// ======================== Invoice Table ========================
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      // Table Header
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 16,
                        ),
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFEBEE),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Text(
                                "JOB TYPE",
                                style: AppTextStyle.body_3_12(
                                  color: AppColors.black500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "VRN",
                                style: AppTextStyle.body_3_12(
                                  color: AppColors.black500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "MODEL",
                                style: AppTextStyle.body_3_12(
                                  color: AppColors.black500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "Total (£)",
                                style: AppTextStyle.body_3_12(
                                  color: AppColors.black500,
                                ),
                                textAlign: TextAlign.right,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Table Content
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 16,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Text(
                                job?.jobType ?? "—",
                                style: AppTextStyle.body_2_14(
                                  color: AppColors.black500,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                job?.vrn ?? "—",
                                style: AppTextStyle.body_2_14(
                                  color: AppColors.black500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                job?.model ?? "—",
                                style: AppTextStyle.body_2_14(
                                  color: AppColors.black500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "£${data.mechanicTotal.toStringAsFixed(2)}",
                                style: AppTextStyle.body_2_14(
                                  color: AppColors.black500,
                                ),
                                textAlign: TextAlign.right,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                /// ======================== Pricing Summary ========================
                Container(
                  constraints: BoxConstraints(
                    minWidth: MediaQuery.of(context).size.width * 0.5,
                  ),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: [
                      _buildPriceRow(
                        "Subtotal without VAT",
                        "£${_subWithoutVat(data.mechanicTotal, data.mechanicVat).toStringAsFixed(2)}",
                      ),
                      const SizedBox(height: 12),

                      _buildPriceRow(
                        "VAT ${receiver?.vatRate} % of 100 ",
                        "£${data.mechanicVat.toStringAsFixed(2)}",
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Divider(thickness: 1, color: Colors.black26),
                      ),
                      _buildPriceRow(
                        "TOTAL AMOUNT DUE",
                        "£${data.mechanicTotal.toStringAsFixed(2)}",
                        isTotal: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                /// ======================== Action Buttons ========================
                CustomButton(
                  onPressed: () {
                    // Download PDF
                    _downloadPdf();
                  },
                  text: "Download PDF",
                ),

                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "$label: ",
          style: AppTextStyle.body_4_10(color: AppColors.black400),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Flexible(
          child: Text(
            value,
            style: AppTextStyle.body_3_12(color: AppColors.black500),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRow(String label, String price, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: isTotal
                ? AppTextStyle.sub_h4_16(color: AppColors.black500)
                : AppTextStyle.body_2_14(color: AppColors.black400),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 16),
        Text(
          price,
          style: isTotal
              ? AppTextStyle.sub_h4_16(color: AppColors.black500)
              : AppTextStyle.body_2_14(color: AppColors.black500),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
