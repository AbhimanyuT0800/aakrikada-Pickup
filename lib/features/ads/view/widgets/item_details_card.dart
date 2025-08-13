import 'package:aakrikada_pickup/core/colorpallets/colorpallets.dart';
import 'package:aakrikada_pickup/features/ads/view/pages/order_details_page.dart';
import 'package:aakrikada_pickup/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ItemDetailsCard extends StatelessWidget {
  const ItemDetailsCard({super.key, this.isOutForPicUp, this.isleading});

  final bool? isOutForPicUp;
  final bool? isleading;

  @override
  Widget build(BuildContext context) {
    // language provider
    final lang = AppLocalizations.of(context)!;

    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,

      onTap: () {
        if (isleading == null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => OrderDetailsPage()),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          color: Colorpallets.grey50Color,
        ),
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            SizedBox(
              width: 88,
              child: Image.asset('assets/images/img_demo.jpeg'),
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Chair',
                  style: TextStyle(fontSize: 16, color: Colorpallets.greyColor),
                ),
                Text(
                  'Plastic',
                  style: TextStyle(
                    color: Colorpallets.greenColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '11 july 2002,11:00 am',
                  style: TextStyle(fontSize: 16, color: Colorpallets.greyColor),
                ),
              ],
            ),
            Spacer(),
            isOutForPicUp != null
                ? Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Text(
                          isOutForPicUp! ? lang.outForPickup : lang.created,
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          // TODO
                        },
                        icon: isleading != null
                            ? SizedBox()
                            : Icon(
                                Icons.arrow_forward_ios,
                                color: Colorpallets.greenColor,
                              ),
                      ),
                    ],
                  )
                : IconButton(
                    onPressed: () {},
                    icon: isleading != null
                        ? SizedBox()
                        : Icon(
                            Icons.arrow_forward_ios,
                            color: Colorpallets.greenColor,
                          ),
                  ),
          ],
        ),
      ),
    );
  }
}
