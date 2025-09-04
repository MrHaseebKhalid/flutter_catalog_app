import "package:flutter/material.dart";
import "package:flutter_catalog/core/store.dart";
import "package:flutter_catalog/models/cart.dart";
import "package:velocity_x/velocity_x.dart";

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: context.theme.canvasColor,
        title: "Cart".text.color(context.theme.hintColor).make(),
      ),
      body: Column(
        children: [_CartList().p32().expand(), Divider(), _CartTotal()],
      ),
    );
  }
}

class _CartTotal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final CartModel cart = (VxState.store as MyStore).cart;
    return SizedBox(
      height: 200,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          VxConsumer(
            mutations: {RemoveMutation},
            builder: (context, store, status) =>
                "\$${cart.totalPrice}".text.blue700.xl4.make(),
          ),
          30.widthBox,
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: "Buying not supported yet.".text.make()),
              );
            },
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(
                context.theme.focusColor,
              ),
            ),

            child: "Buy".text.white.bold.xl.make(),
          ).wh(100, 50),
        ],
      ),
    );
  }
}

class _CartList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    VxState.watch(context, on: [RemoveMutation]);
    final CartModel cart = (VxState.store as MyStore).cart;

    return cart.items.isEmpty
        ? "Nothing to show".text.xl3.makeCentered()
        : ListView.builder(
            itemCount: cart.items.length,
            itemBuilder: (context, index) => ListTile(
              leading: Icon(Icons.done, color: Colors.green),
              trailing: IconButton(
                onPressed: () => RemoveMutation(item: cart.items[index]),

                icon: Icon(
                  Icons.remove_circle_outline,
                  color: Colors.redAccent,
                ),
              ),
              title: cart.items[index].name.text.make(),
            ),
          );
  }
}
