import 'dart:convert';
import "package:http/http.dart" as http;

import 'package:flutter/material.dart';
import 'package:wallpaper_app/fullscreen..dart';
import 'package:wallpaper_app/search.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List image = [];
  int page = 1;
  bool hasMore = true;
  var search = TextEditingController();

  Future fetchapi() async {
    await http
        .get(
          Uri.parse("https://api.pexels.com/v1/curated?per_page=80"),
          headers: {
            "Authorization":
                "eNLhBSDROLefLsGaDTlzG3E0217yYp4uiU5rLzFFIH46fbqAxUxbuv7X",
          },
        )
        .then((value) {
          final code = jsonDecode(value.body);
           print(code["next_page"]);
          setState(() {
            image = code["photos"];
            hasMore = code["next_page"] != null;
          });
        });
  }

 Future loadmore() async {
    page = page + 1;
    String uri =
        "https://api.pexels.com/v1/curated?per_page=80&page=$page";
    await http
        .get(
          Uri.parse(uri),
          headers: {
            "Authorization":
                "eNLhBSDROLefLsGaDTlzG3E0217yYp4uiU5rLzFFIH46fbqAxUxbuv7X",
          },
        )
        .then((value) {
          final result = jsonDecode(value.body);
          setState(() {
            image.addAll(result["photos"]);
            hasMore = result["next_page"] != null;
          });
        });
  }

  @override
  void initState() {
    super.initState();
    fetchapi();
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
            return Search(searchq: search.text);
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
                style: TextStyle(color: Colors.black, fontSize: 18),
              ),
              TextSpan(
                text: "APP",
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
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
            padding: const EdgeInsets.symmetric(horizontal: 24),
            margin: const EdgeInsets.symmetric(horizontal: 24),
            width: 250,
            height: 45,
            decoration: BoxDecoration(
              color: const Color(0xfff5f8fd),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: search,
                    decoration: InputDecoration(
                      hintText: "Search",
                      suffixIcon: IconButton(
                        onPressed: () {
                          searchhandler();
                        },
                        icon: const Icon(Icons.search),
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Column(
                children: <Widget>[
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
                                    imageurl: image[index]["src"]["large2x"],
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
                      },
                    ),
                  ),
                  if (hasMore)  ElevatedButton(
                      onPressed: () {
                        loadmore();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        minimumSize: const Size(double.infinity, 40),
                      ),
                      child: const Center(
                        child: Text(
                          "Load More",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                   
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
