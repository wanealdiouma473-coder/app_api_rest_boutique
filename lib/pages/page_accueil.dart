import 'dart:convert';
import 'package:app_api_rest_boutique/components/end_drawer_perso.dart';
import 'package:app_api_rest_boutique/services/api_services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  List<Map<String, dynamic>> data = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    ApiServices apiServices = ApiServices();
    apiServices.getData("https://jsonplaceholder.typicode.com/users").then((result) {
      print(jsonEncode(result));
      setState(() {
        isLoading = false;
        data = List<Map<String, dynamic>>.from(result);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const EndDrawerPerso(),
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: const Text('Page Accueil'),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(10),
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 3,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: isLoading
              ? const CircularProgressIndicator()
              : (data.isNotEmpty
                  ? ListView.separated(
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: CircleAvatar(
                            radius: 30,
                            child: ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: "https://picsum.photos/seed/${data[index]['id']}/60/60",
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => const CircularProgressIndicator(),
                                errorWidget: (context, url, error) => const Icon(Icons.person, size: 30),
                              ),
                            ),
                          ),
                          title: Text(data[index]['name']),
                          subtitle: Text(data[index]['email']),
                        );
                      },
                      separatorBuilder: (context, index) => Divider(
                        color: Theme.of(context).colorScheme.tertiary,
                        thickness: 4,
                      ),
                      itemCount: data.length,
                    )
                  : Text(
                      "List vide !",
                      style: Theme.of(context).textTheme.headlineMedium,
                    )),
        ),
      ),
    );
  }
}