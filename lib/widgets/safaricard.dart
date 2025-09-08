import 'package:flutter/material.dart';
import '../models/safaries.dart';


class SafariCard extends StatelessWidget {
const SafariCard({super.key, required this.safari, this.onTap});
final Safari safari;
final VoidCallback? onTap;


@override
Widget build(BuildContext context) {
return InkWell(
onTap: onTap,
borderRadius: BorderRadius.circular(16),
child: ClipRRect(
borderRadius: BorderRadius.circular(16),
child: Stack(
fit: StackFit.expand,
children: [
Hero(
tag: 'safari-img-${safari.id}',
child: Image.asset(
safari.imageAsset,
fit: BoxFit.cover,
),
),
Container(
decoration: const BoxDecoration(
gradient: LinearGradient(
begin: Alignment.bottomCenter,
end: Alignment.topCenter,
colors: [Colors.black54, Colors.transparent],
),
),
),
Positioned(
left: 12,
right: 12,
bottom: 12,
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
safari.name,
style: Theme.of(context).textTheme.titleMedium?.copyWith(
color: Colors.white,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 4),
Text(
safari.location,
style: Theme.of(context).textTheme.bodySmall?.copyWith(
color: Colors.white70,
),
),
],
)
),
)
),
}