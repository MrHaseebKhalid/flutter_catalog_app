// ignore_for_file: public_member_api_docs, sort_constructors_first
import "package:cached_network_image/cached_network_image.dart";
import "package:flutter/material.dart";
import "package:flutter_catalog/widgets/home_widgets/add_to_cart.dart";
import "package:velocity_x/velocity_x.dart";
import "package:flutter_catalog/models/catalog.dart";

class HomeDetailPage extends StatelessWidget {
  final Item catalog;
  const HomeDetailPage({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: context.theme.canvasColor),
      bottomNavigationBar: OverflowBar(
        alignment: MainAxisAlignment.spaceBetween,
        children: [
          "\$${catalog.price}".text.xl3.blue700
              .fontWeight(FontWeight.w900)
              .make(),
          AddToCart(catalog: catalog),
        ],
      ).p32().color(context.theme.canvasColor),
      body: SafeArea(
        child: Column(
          children: [
            Hero(
              tag: Key(catalog.id.toString()),
              child: CachedNetworkImage(
                imageUrl: catalog.image,
                placeholder: (context, url) =>
                    Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ).centered().h32(context).pOnly(top: 10, right: 15, left: 15),
            Expanded(
              child: SafeArea(
                child: VxArc(
                  height: 25.0,
                  arcType: VxArcType.convey,
                  edge: VxEdge.top,
                  child: Container(
                    color: context.theme.cardColor,
                    width: context.screenWidth,
                    child: Column(
                      children: [
                        catalog.name.text.bold.center
                            .size(23)
                            .color(context.theme.hintColor)
                            .make(),
                        catalog.disc.text.center
                            .size(14)
                            .textStyle(context.captionStyle)
                            .make(),
                        catalog.explain.text
                              .size(8)
                              .textStyle(context.captionStyle)
                              .make()
                              .p16(),
                      ],
                    ).pOnly(top: 30.0),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
