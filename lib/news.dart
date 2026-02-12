import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:newsapp_mvp1/description.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:group_button/group_button.dart';

void main() {
  runApp(MyAtoZ());
}

class MyAtoZ extends StatelessWidget {
  const MyAtoZ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MyAtoZ1());
  }
}

class MyAtoZ1 extends StatefulWidget {
  final String? name;
  const MyAtoZ1({super.key, this.name});

  @override
  State<MyAtoZ1> createState() => _MyAtoZ1State();
}

class _MyAtoZ1State extends State<MyAtoZ1> {
  GroupButtonController day = GroupButtonController();
  GroupButtonController type = GroupButtonController();
  List news = [];

  Future<void> dataFetch({String? type, String? country}) async {
    var response = await http.get(
      Uri.parse(
        "https://newsapi.org/v2/top-headlines?country=$country&category=$type&apiKey=360db97928e84df3bca46b47b53918b7",
      ),
    );
    if (response.statusCode == 200) {
      print("res ${response.body}");
      var data = json.decode(response.body);

      setState(() {
        news = data["articles"] ?? [];
      });
    } else {
      print("No Data Found");
    }
  }

  @override
  void initState() {
    day.selectIndex(1);
    // type.selectIndex(0);
    dataFetch(type: "technology", country: "us");
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,

      //Appbar
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.fromLTRB(90, 0, 0, 0),
          child: Text(
            "A-Z NEWS ",
            //${widget.name}
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
        leading: Icon(Icons.menu, color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
            child: Icon(Icons.light_mode, color: Colors.white),
          ),
        ],
        backgroundColor: Colors.red,
        toolbarHeight: 70,
      ),

      body: Column(
        children: [
          SizedBox(height: 20),
          Text("Welcome ${widget.name}", style: TextStyle(color: Colors.red)),
          //sizedbox
          SizedBox(height: 20),

          //GroupButton
          Padding(
            padding: const EdgeInsets.fromLTRB(5, 0, 0, 0),
            child: GroupButton(
              controller: day,
              isRadio: true,
              buttons: ["Yesterday", "Today", "Tomorrow"],
              options: GroupButtonOptions(
                selectedShadow: [
                  BoxShadow(
                    color: Colors.grey.shade400,
                    offset: Offset(3, 3),
                    blurRadius: 4,
                  ),
                ],

                selectedBorderColor: Colors.red,
                selectedColor: Colors.grey.shade100,
                selectedTextStyle: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
                borderRadius: BorderRadius.circular(15),
                buttonHeight: 50,
                buttonWidth: 120,
                // mainGroupAlignment: MainGroupAlignment.spaceEvenly,
                //   groupRunAlignment: GroupRunAlignment.spaceEvenly
              ),
            ),
          ),

          //SizedBox
          SizedBox(height: 10),

          //line
          Divider(color: Colors.orange.shade100, thickness: 2),

          //SizedBox
          SizedBox(height: 20),

          //Button
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                  child: GroupButton(
                    controller: type,
                    isRadio: true,
                    onSelected: (name, index, isSelected) {
                      setState(() {
                        if (index == 1) {
                          dataFetch(type: "politics", country: "us");

                          print("Index One Selected");
                        } else if (index == 3) {
                          dataFetch(type: "sports", country: "us");

                          print("Index 3 Selected");
                        } else if (index == 2) {
                          dataFetch(type: "politics", country: "us");

                          print("Index 2 Selected");
                        } else if (index == 0) {
                          dataFetch(type: "entertainment", country: "us");

                          print("Index 0 Selected");
                        } else if (index == 4) {
                          dataFetch(type: "health", country: "us");

                          print("Index 4 Selected");
                        }
                      });
                    },
                    buttons: [
                      "Breaking News",
                      "Politics",
                      "International",
                      "Sports",
                      "Religinal",
                    ],
                    options: GroupButtonOptions(
                      selectedShadow: [
                        BoxShadow(
                          color: Colors.grey.shade400,
                          offset: Offset(3, 3),
                          blurRadius: 4,
                        ),
                      ],

                      selectedBorderColor: Colors.red,
                      selectedColor: Colors.grey.shade100,
                      selectedTextStyle: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                      borderRadius: BorderRadius.circular(15),
                      buttonHeight: 60,
                      buttonWidth: 150,
                      // mainGroupAlignment: MainGroupAlignment.spaceEvenly,
                      //   groupRunAlignment: GroupRunAlignment.spaceEvenly
                    ),
                  ),
                ),
              ],
            ),
          ),

          //sizedbox
          SizedBox(height: 5),

          //Scroll Hint
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text("Scroll", style: TextStyle(color: Colors.grey.shade400)),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                child: Icon(Icons.arrow_right_alt, color: Colors.grey.shade400),
              ),
            ],
          ),

          //line
          Divider(color: Colors.orange.shade100, thickness: 2),

          //Sizedbox
          SizedBox(height: 5),

          //Hint
          Text(
            "---Tap to see Briefly---",
            style: TextStyle(color: Colors.grey.shade400, fontSize: 10),
          ),

          //sizedbox
          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: news.length,
              itemBuilder: (BuildContext context, int index) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => MyDes(
                                des: news[index]["description"],
                                title: news[index]["title"],
                                imageUrl: news[index]["urlToImage"],
                                author: news[index]["author"],
                                publishedAt: news[index]["publishedAt"],
                              ),
                            ),
                          );
                        },
                        child: Container(
                          width: 400,
                          height: 150,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: Colors.white),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade400,
                                offset: Offset(3, 3),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              //images
                              Padding(
                                padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                                child: Container(
                                  width: 150,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    border: Border.all(
                                      color: Colors.grey.shade300,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.shade200,
                                        offset: Offset(2, 2),
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: news[index]["urlToImage"] == null
                                      ? Image.asset(
                                    'assets/images/breaking.png',
                                    fit: BoxFit.cover,
                                  )
                                      : CachedNetworkImage(
                                    imageUrl: news[index]["urlToImage"].toString(),
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) =>
                                        Center(child: CircularProgressIndicator()),
                                    errorWidget: (context, url, error) =>
                                        Image.asset(
                                          'assets/images/breaking.png',
                                          fit: BoxFit.cover,
                                        ),
                                  ),

                                ),
                              ),
                              SizedBox(width: 10, height: 55),

                              //titles
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 30),
                                    SizedBox(
                                      width: 170,
                                      height: 35,
                                      child: Text(
                                        news[index]["title"],
                                        maxLines: 2,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 7),
                                    Row(
                                      children: [
                                        Text(
                                          "Author: ",
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontSize: 10,
                                          ),
                                        ),
                                        news[index]["author"] == null
                                            ? Text(
                                                "UnKnown Author",
                                                style: TextStyle(fontSize: 10),
                                              )
                                            : SizedBox(
                                                width: 140,
                                                child: Text(
                                                  news[index]["author"],
                                                  maxLines: 1,
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                  ),
                                                ),
                                              ),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Row(
                                      children: [
                                        Text(
                                          "Publish: ",
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontSize: 10,
                                          ),
                                        ),
                                        Text(
                                          news[index]["publishedAt"],
                                          style: TextStyle(fontSize: 10),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Row(
                                      children: [
                                        Text(
                                          "Url: ",
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontSize: 10,
                                          ),
                                        ),
                                        SizedBox(
                                          // height: 10,
                                          width: 160,
                                          child: Text(
                                            news[index]["url"],
                                            maxLines: 1,
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: Colors.blue,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(1, 12, 0, 8),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Icon(
                                      Icons.save_alt,
                                      size: 20,
                                      color: Colors.grey,
                                    ),
                                    Icon(
                                      Icons.ios_share,
                                      size: 20,
                                      color: Colors.grey,
                                    ),
                                    Icon(
                                      Icons.thumb_up_outlined,
                                      size: 20,
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
