import 'package:flutter/material.dart';
class AuthScreen extends StatelessWidget { const AuthScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Auth"); }
class SearchScreen extends StatelessWidget { const SearchScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Search"); }
class CartScreen extends StatelessWidget { const CartScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Cart"); }
class WishlistScreen extends StatelessWidget { const WishlistScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Wishlist"); }
class OrdersScreen extends StatelessWidget { const OrdersScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Orders"); }
class ProfileScreen extends StatelessWidget { const ProfileScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Profile"); }
class SettingsScreen extends StatelessWidget { const SettingsScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Settings"); }
class NotificationsScreen extends StatelessWidget { const NotificationsScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Notifications"); }
class CategoriesScreen extends StatelessWidget { const CategoriesScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Categories"); }
class ReviewsScreen extends StatelessWidget { const ReviewsScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Reviews"); }
class PaymentsScreen extends StatelessWidget { const PaymentsScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Payments"); }
class HelpCenterScreen extends StatelessWidget { const HelpCenterScreen({super.key});
  @override Widget build(BuildContext c)=> const _Holder(title: "Help Center"); }

class _Holder extends StatelessWidget {
  final String title; const _Holder({required this.title, super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title  Coming soon',
        style: Theme.of(context).textTheme.titleLarge)),
    );
  }
}
