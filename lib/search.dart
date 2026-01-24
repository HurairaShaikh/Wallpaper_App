import 'package:flutter/material.dart';
import 'dart:convert';
import "package:http/http.dart" as http;
import 'package:wallpaper_app/fullscreen..dart';


class Search extends StatefulWidget {
  final String searchq;
  const Search({super.key, required this.searchq});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  List image = [];
  var search = TextEditingController();
  fetchapi(String query) async {
    await http.get(
      Uri.parse(
          "https://api.pexels.com/v1/search?query=$query&per_page=15&page=1"),
      headers: {
        "Authorization":
            "eNLhBSDROLefLsGaDTlzG3E0217yYp4uiU5rLzFFIH46fbqAxUxbuv7X"
      },
    ).then((value) {
      final code = jsonDecode(value.body);
      // print(code);
      setState(() {
        image.addAll(code["photos"]);
      });
    });
  }

  @override
  void initState() {
    super.initState();
    fetchapi(widget.searchq);
  }

  bool haserror = false;
  void searchhandler() {
    if (search.text.isEmpty) {
      setState(() {
        haserror = true;
      });
    } else {
      setState(() {
        haserror = false;
      });
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return Search(
              searchq: search.text,
            );
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        
        title: RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "WALLPAPER ",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                ),
              ),
              TextSpan(
                text: "APP",
                style: TextStyle(
                    color: Colors.blue,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: 250,
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            margin: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color(0xfff5f8fd),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: search,
                    decoration: InputDecoration(
                      hintText: "Search",
                      
                      border: InputBorder.none,
                      suffixIcon: IconButton(
                        onPressed: () {
                          searchhandler();
                        },
                        icon: const Icon(Icons.search),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Column(
                children: [
                  Expanded(
                      child: GridView.builder(
                          itemCount: image.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 6,
                            childAspectRatio: 2 / 3,
                            crossAxisSpacing: 6,
                          ),
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return Fullscreen(
                                        imageurl: image[index]["src"]
                                            ["large2x"],
                                      );
                                    },
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  color: Colors.black,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child: Image.network(
                                    image[index]["src"]["tiny"],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            );
                          }))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
