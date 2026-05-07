import 'package:flutter/material.dart';
import 'package:flutter_homework_8/screens/plantDetaiils.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plant App',
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({
    super.key,
  });

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
   final List<String> plantImages=[
    'images/p1.jpg',
    'images/p2.jpg',
    'images/p3.jpg',
    'images/p4.jpg',
    'images/p5.jpg'
  ];
  final List<String> plantNames = [
    'SAMANTHA',
    'ANGELICA',
    'MATILDA',
    'JASMINE', 
    'SAGE'];
  final List<String> plantPrices = [
    '\$240',
    '\$350',
    '\$180',
    '\$200',
    '\$300'];
  final List<String> plantCountries = [
    'RUSSIA', 
    'BRAZIL',
    'KOREA',
    'THAILAND',
    'RUSSIA'];
  int bottomIndex =0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu,color: Colors.white,),
        backgroundColor: Colors.green,
      ),
      body:  SingleChildScrollView(
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 110,
                padding: EdgeInsets.only(top: 0),
                margin: EdgeInsets.only(bottom: 30),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(35),
                    bottomRight: Radius.circular(35))
                    ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Text('Hi Uishopy!',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 26)),
                      Spacer(),
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        foregroundImage: AssetImage('images/logo.png'),
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.only(left: 20,top: 5,right: 10),
                  margin: EdgeInsets.symmetric(horizontal: 20,),
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 10),
                        blurRadius: 50,
                        color: Colors.green
                      )
                    ]
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search',
                      hintStyle: TextStyle(
                        color: Colors.green
                      ),
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      suffixIcon: Icon(Icons.search,color: Colors.green,) 
                    ),
                  ),
                ),
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 14),
            child: Row(
              children: [
                Text('Recommanded',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22,color: Colors.green),),
                Spacer(),
                ElevatedButton(
                  onPressed: (){
            
                }, child: Text('More',style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold),))
              ],
            ),
          ),
          SizedBox(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: plantImages.length,
              itemBuilder: (context,index){
                return InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(
              builder: (context)=> Plantdetaiils(
              name : plantNames[index],
              image : plantImages[index],
              price : plantPrices[index],
              country: plantCountries[index],
            )));
                  },
                  child: SizedBox(
                    width: 200,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(plantImages[index],height: 160,width: double.infinity,fit: BoxFit.fill,),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Text(plantNames[index].toUpperCase(),style: TextStyle(fontSize: 16,color: Colors.black,fontWeight: FontWeight.bold),),
                                Spacer(),
                                Text(plantPrices[index],style: TextStyle(fontSize: 14,color: Colors.green),)
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(plantCountries[index],style: TextStyle(fontSize: 15,color: Colors.grey),),
                          )
                        ],
                      ),
                    ),
                  ),
                );
              }
              ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20,vertical: 10),
            child: Row(
              children: [
                Text('Featured Plants',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22,color: Colors.green),),
                Spacer(),
                ElevatedButton(onPressed: (){
            
                }, child: Text('More',style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold),))
              ],
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 250,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: plantImages.length,
              itemBuilder: (context,index){
                return SizedBox(
                  width: 250,
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Container(
                      child: Image.asset(plantImages[index],height: 160,width: double.infinity,fit: BoxFit.fill,),
                    ),
                  ),
                );
              }
              ),
          ),
        ],
      ),
    ),
    bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          bottomIndex = value;
          setState(() {
            
          });
        },
        currentIndex: bottomIndex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.star),label: 'star'),
          BottomNavigationBarItem(icon: Icon(Icons.home),label: 'home'),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: 'person')
        ]),
    );
  }
}