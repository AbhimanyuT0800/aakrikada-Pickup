import 'package:aakrikada_pickup/core/colorpallets/colorpallets.dart';
import 'package:aakrikada_pickup/features/ads/view/widgets/item_details_card.dart';
import 'package:aakrikada_pickup/features/auth/view/widgets/auth_common_btn_widget.dart';
import 'package:aakrikada_pickup/l10n/app_localizations.dart';

import 'package:flutter/material.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colorpallets.whiteColor,

      body: Stack(
        children: [
          // Top Gradient Background
          Container(
            height: 180,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(14),
                bottomRight: Radius.circular(14),
              ),
              gradient: LinearGradient(
                colors: [Color(0xFFDCFFF1), Color(0xFFCEF0FC)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),

          // Scrollable Body Content
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 16,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          // close btn
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.arrow_back,
                          color: Colorpallets.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        lang.orderDetails,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colorpallets.primary,
                        ),
                      ),
                    ],
                  ),
                ),

                // Item Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ItemDetailsCard(isleading: false),
                ),

                const SizedBox(height: 16),

                // Details section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFB),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colorpallets.primary.withOpacity(0.15),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colorpallets.grey50Color,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Summary
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    lang.summary,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "Rubber gloves",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Approx no. of items
                        Text(
                          lang.approxNbr,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text("600", style: TextStyle(fontSize: 14)),

                        const SizedBox(height: 20),
                        // PRIORITY
                        Text(
                          lang.priority,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text("High", style: TextStyle(fontSize: 14)),

                        SizedBox(height: 20),
                        // Prefferd time
                        Text(
                          lang.preferrrdPickup,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "2025-05-04  6:00 pm",
                          style: TextStyle(fontSize: 14),
                        ),
                        SizedBox(height: 20),

                        // adress section
                        Text(
                          lang.address,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Test address \n test \n 673507 \n Phone : 9000000080",
                          style: TextStyle(fontSize: 14),
                        ),
                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colorpallets.pinkColor,
                          ),
                          child: Text(
                            'NAVIGATE',
                            style: TextStyle(
                              color: Colorpallets.whiteColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
      // sent quote btn
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: AuthCommonButton(tittle: 'START RIDE', onpressed: () {}),
      ),
    );
  }
}
