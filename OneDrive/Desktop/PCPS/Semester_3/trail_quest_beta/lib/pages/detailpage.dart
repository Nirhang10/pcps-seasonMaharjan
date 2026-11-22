import 'package:flutter/material.dart';
import 'package:trail_quest_beta/pages/dashboard.dart';

class detailpage extends StatefulWidget {
  const detailpage({super.key});

  @override
  State<detailpage> createState() => detailpageState();
}

class detailpageState extends State<detailpage> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 60,),
          //first Row
          Row(
              children: [
                Stack(
                    children: [
                      Container(
                        width: size.width,
                        height: size.height/5,
                        child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3zugJ5zK26FmhCa9t6RMRgSrSlCFPdz6wguWt5II3bmbB3YEcFlY7yqI0&s=10",
                          fit: BoxFit.cover,),

                      ),
                      Padding(
                          padding: const EdgeInsets.only(top: 20,left: 20),
                          child: Icon(Icons.arrow_back,
                              size: 40,
                              color: Colors.white)),
                      Positioned(
                        right: 20,
                        child: Padding(
                            padding: const EdgeInsets.only(top: 20,left: 20),
                            child: Icon(Icons.share,
                                size: 40,
                                color: Colors.white)
                        ),
                      ),

                      Container(
                        width: size.width,
                        height: size.height/5,
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 15,left: 20),
                            child: Icon(Icons.play_circle_fill,
                              size: 55,
                              color: Colors.white)),
                      ),
                      ),
                    ]

                )
              ]
          ),
          dashboardState.verticallistCard(size,"Hello PCPS news","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3zugJ5zK26FmhCa9t6RMRgSrSlCFPdz6wguWt5II3bmbB3YEcFlY7yqI0&s=10","02 Feb 2026","BBC News"),
          dashboardState.verticallistCard(size,"Hello PCPS news","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3zugJ5zK26FmhCa9t6RMRgSrSlCFPdz6wguWt5II3bmbB3YEcFlY7yqI0&s=10","02 Feb 2026","BBC News"),
          dashboardState.verticallistCard(size,"Hello PCPS news","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3zugJ5zK26FmhCa9t6RMRgSrSlCFPdz6wguWt5II3bmbB3YEcFlY7yqI0&s=10","02 Feb 2026","BBC News"),
          dashboardState.verticallistCard(size,"Hello PCPS news","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3zugJ5zK26FmhCa9t6RMRgSrSlCFPdz6wguWt5II3bmbB3YEcFlY7yqI0&s=10","02 Feb 2026","BBC News"),
          dashboardState.verticallistCard(size,"Hello PCPS news","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3zugJ5zK26FmhCa9t6RMRgSrSlCFPdz6wguWt5II3bmbB3YEcFlY7yqI0&s=10","02 Feb 2026","BBC News"),
          dashboardState.verticallistCard(size,"Hello PCPS news","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3zugJ5zK26FmhCa9t6RMRgSrSlCFPdz6wguWt5II3bmbB3YEcFlY7yqI0&s=10","02 Feb 2026","BBC News"),
          dashboardState.verticallistCard(size,"Hello PCPS news","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3zugJ5zK26FmhCa9t6RMRgSrSlCFPdz6wguWt5II3bmbB3YEcFlY7yqI0&s=10","02 Feb 2026","BBC News"),
          dashboardState.verticallistCard(size,"Hello PCPS news","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3zugJ5zK26FmhCa9t6RMRgSrSlCFPdz6wguWt5II3bmbB3YEcFlY7yqI0&s=10","02 Feb 2026","BBC News"),
        ],
      ),
      ),
      );
  }
}