// ignore_for_file: public_member_api_docs, sort_constructors_first
import "package:flutter/material.dart";
import "package:flutter_catalog/models/catalog.dart";
import "package:flutter_catalog/pages/home_detail_page.dart";
import "package:flutter_catalog/widgets/home_widgets/add_to_cart.dart";
import "package:flutter_catalog/widgets/home_widgets/catalog_image.dart";
import "package:velocity_x/velocity_x.dart";

class CatalogList extends StatelessWidget {
  const CatalogList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: CatalogModel.items!.length,
      itemBuilder: (context, index) {
        final catalog = CatalogModel.items![index];
        return InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomeDetailPage(catalog: catalog),
            ),
          ),
          child: CatalogItem(catalog: catalog),
        );
      },
    );
  }
}

class CatalogItem extends StatelessWidget {
  final Item catalog;
  const CatalogItem({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return VxBox(
      child: Row(
        children: [
          Hero(
            tag: Key(catalog.id.toString()),
            child: CatalogImage(image: catalog.image),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  catalog.name.text.bold.lg
                      .color(context.theme.hintColor)
                      .make(),
                  catalog.disc.text
                      .textStyle(context.captionStyle)
                      .make()
                      .pOnly(right: 5.0),
                  15.heightBox,

                  OverflowBar(
                    alignment: MainAxisAlignment.spaceBetween,
                    children: [
                      "\$${catalog.price}".text.bold.make(),
                      AddToCart(catalog: catalog),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).color(context.theme.cardColor).rounded.square(150).make().py12();
  }
}

