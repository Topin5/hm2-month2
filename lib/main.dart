import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          body: TabBarView(
            children: [
              Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      itemCount: 20,
                      separatorBuilder: (context, index) => Divider(),
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text('hakers group ${index + 1}'),
                          subtitle: Text('admin ${index + 1}'),
                          leading: Icon(Icons.groups_3),
                        );
                      },
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [
                  DropdownButton(
                    dropdownColor: Colors.redAccent,
                    value: "one",
                    items: ['one', 'to', 'three'].map((String value) {
                      return DropdownMenuItem(value: value, child: Text(value));
                    }).toList(),
                    onChanged: (String? value) {},
                  ),
                  IconButton(onPressed: () {}, icon: Icon(Icons.man)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          Container(
                            child: Image(
                            image: NetworkImage(
                              'data:image/jpeg;base64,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',
                            ),
                          ),
                          ),
                          Container(
                            margin: EdgeInsets.only(left: 35,top: 50),
                            child: Text(
                            'это фото сделано вручную без ии',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),)
                          

                          
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          appBar: AppBar(
            title: Text(
              'герои',
              style: TextStyle(color: Colors.deepOrange, height: 50),
            ),
            bottom: TabBar(
              tabs: [
                Tab(
                  icon: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.engineering),
                  ),
                  text: 'enginers',
                ),
                Tab(
                  child: Image(
                    image: NetworkImage(
                      'data:image/jpeg;base64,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',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
