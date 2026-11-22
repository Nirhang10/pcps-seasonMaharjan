import 'package:flutter/material.dart';
import 'detailpage.dart';

class dashboard extends StatefulWidget {
  const dashboard({super.key});

  @override
  State<dashboard> createState() => dashboardState();
}

class dashboardState extends State<dashboard> {

  horizontalllistCard(size, title, url, date)
  {
    return  GestureDetector(
      onTap: (){
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => const detailpage(),
          ),
        );
      },
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.all(15),
            height: size.height/4.5,
            width: size.width/1.2,
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(15),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(url,
                fit: BoxFit.contain,),
            ),
          ),
          Container(
            margin: EdgeInsets.all(15),
            height: size.height/4.5,
            width: size.width/1.2,
            decoration: BoxDecoration(
              color: Colors.black45,
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          Positioned(
            bottom: 45,
            left: 30,
            child: Container(
              width: size.width/2,
              child: Text(title,
                style: TextStyle(color: Colors.white,fontSize:14),
                maxLines: 2,overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Positioned(
            bottom: 25 ,
            left: 30,
            child: Container(
              width: size.width/2,
              child: Text(date,
                style: TextStyle(color: Colors.white,fontSize:14),
                maxLines: 2,overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Positioned(
            bottom: 25 ,
            left: 190,
            child: Container(
                width: size.width/2,
                child: Icon(Icons.play_circle_fill,
                  color: Colors.white,
                  size:40,
                )
            ),
          )
        ],
      ),
    );
  }

  static verticallistCard(size, title, url, date, source) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.yellow, width: 2),
      ),
      child: Row(
        children: [
          Column(
            children: [
              Stack(
                children: [
                  Container(
                    margin: const EdgeInsets.all(5),
                    height: 100,
                    width: 100,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        url,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const Positioned(
                    top: 30,
                    left: 30,
                    child: Icon(
                      Icons.play_circle_fill,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        source,
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.greenAccent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        date,
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Colors.lightBlue,
        appBar: AppBar(
          leading: const Icon(Icons.add),
          title: const Text("News"),
          centerTitle: true,
          actions: const [
            Icon(Icons.favorite),
          ],
        ),
        body: Column(
          children: [
            //horizontal scroll
            Row(
                children: [
                  Container(
                    width: size.width,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          Row(
                              children: [
                                horizontalllistCard(size,"Hello PCPS news","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3zugJ5zK26FmhCa9t6RMRgSrSlCFPdz6wguWt5II3bmbB3YEcFlY7yqI0&s=10","02 Feb 2026",),
                                horizontalllistCard(size,"MOrning","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3zugJ5zK26FmhCa9t6RMRgSrSlCFPdz6wguWt5II3bmbB3YEcFlY7yqI0&s=10","03 Feb 2025",)
                              ]
                          ),
                        ],
                      ),
                    ),
                  )
                ]
            ),

            //vertical Scroll

            Container(
              height: size.height/1.8,
              child: SingleChildScrollView(

                child: Column(
                  children: [
                    verticallistCard(
                        size,
                        "Hello PCPS news",
                        "https://assets-prd.ignimgs.com/2026/07/26/doomsday-button-update1-1785072206433.jpg",
                        "02 Feb 2026",
                        "BBC News"),
                    verticallistCard(
                        size,
                        "Hello PCPS news",
                        "https://assets-prd.ignimgs.com/2026/07/26/doomsday-button-update1-1785072206433.jpg",
                        "02 Feb 2026",
                        "BBC News"),
                    verticallistCard(
                        size,
                        "Hello PCPS news",
                        "https://assets-prd.ignimgs.com/2026/07/26/doomsday-button-update1-1785072206433.jpg",
                        "02 Feb 2026",
                        "BBC News"),
                    verticallistCard(
                        size,
                        "Hello PCPS news",
                        "https://assets-prd.ignimgs.com/2026/07/26/doomsday-button-update1-1785072206433.jpg",
                        "02 Feb 2026",
                        "BBC News"),


                  ],
                ),
              ),
            )
          ],
        )
    );
  }
}