import 'package:flutter/material.dart';
import 'package:safarispot/models/safari_items.dart';
import 'package:safarispot/pages/likedpage.dart';
import 'package:safarispot/widgets/mapcard.dart';
import 'package:safarispot/utility/constants/constant.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override State<ExploreScreen> createState()=> _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  List filtered = safariItems;
  final TextEditingController _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _search.addListener(() => _applyFilter(_search.text));
  }

  void _applyFilter(String q){
    setState(() {
      filtered = q.isEmpty ? safariItems : safariItems.where((s) => s.name.toLowerCase().contains(q.toLowerCase())).toList();
    });
  }

  void _toggleFavorite(SafariItem item){
    setState(() {
      item.isFavorite = !item.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore'),
        actions: [ IconButton(icon: const Icon(Icons.favorite), onPressed: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=> const LikedPage()))) ],
        bottom: PreferredSize(preferredSize: const Size.fromHeight(60), child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(controller: _search, decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search...', filled:true)),
        )),
      ),
      body: ListView.builder(
        itemCount: filtered.length,
        itemBuilder: (ctx,i){
          final s = filtered[i];
          return MapCard(
            location: s.coords, 
            title: s.name,
            isFavorite: s.isFavorite, 
            onFavoriteTap: ()=> _toggleFavorite(s));
        },
      ),
    );
  }
}
