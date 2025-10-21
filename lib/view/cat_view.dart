import 'package:flutter/material.dart';
import 'package:http_request/service/cat_service.dart';

class CatView extends StatefulWidget {
  const CatView({super.key});

  @override
  State<CatView> createState() => _CatViewState();
}

class _CatViewState extends State<CatView> {
  final CatService catService = CatService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kucing Alpin")),
      body: FutureBuilder(
        future: catService.fetchCatData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Text("error bang");
          } else if (snapshot.data!.isEmpty) {
            return const Text("kosong bang");
          }

          final cats = snapshot.data!;
          return ListView.builder(
            itemCount: cats.length,
            itemBuilder: (context, index) {
              final cat = cats[index];
              return ListTile(
                title: Text(cat.breed),
                subtitle: Text(
                  "${cat.country}, ${cat.origin}, ${cat.pattern}, ${cat.coat}",
                ),
              );
            },
          );
        },
      ),
    );
  }
}
