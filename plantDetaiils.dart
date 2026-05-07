import 'package:flutter/material.dart';

class Plantdetaiils extends StatefulWidget {
  final String name;
  final String image;
  final String price;
  final String country;
  const Plantdetaiils({super.key, required this.name,required this.image,required this.price,required this.country});

  @override
  State<Plantdetaiils> createState() => _PlantdetaiilsState();
}

class _PlantdetaiilsState extends State<Plantdetaiils> {
  bool buy = true;
  bool description = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 50,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 70,
                  padding: EdgeInsets.symmetric(vertical: 50),
                  child: Column(
                    children: [
                      imageCard('images/sun.png'),
                      imageCard('images/water.png'),
                      imageCard('images/temperature.png'),
                      imageCard('images/wind.jpg')
                    ],
                  ),
                ),
                SizedBox(width: 30,),
                Expanded(
                  child: Container(
                    height: 550,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(100)),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(50)
                      ),
                      child: Image.asset(widget.image,fit: BoxFit.fill,),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Column(
                    children: [
                      Text(widget.name,style: TextStyle(fontSize: 20,fontWeight: FontWeight.w800),),
                      Text(widget.country,style: TextStyle(fontSize: 14,color: Colors.green),)
                    ],
                  ),
                  Spacer(),
                  Text(widget.price,style: TextStyle(fontSize: 16,color: Colors.green),)
                ],
              ),
            ),
            Container(
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20)
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          buy = true;
                          description =false;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: buy ? Colors.green : Colors.transparent,
                          borderRadius: BorderRadius.circular(25)
                        ),
                        alignment: Alignment.center,
                        child: Text('Buy Now', style: TextStyle(
                          color: buy ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold
                        ),),
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          buy = false;
                          description = true;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: description ? Colors.green : Colors.transparent,
                          borderRadius: BorderRadius.circular(25)
                        ),
                        alignment: Alignment.center,
                        child: Text('Description', style: TextStyle(
                          color: description ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold
                        ),),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
Widget imageCard(String imgPath){
  return Container(
    width: 50,
    height: 50,
    margin: EdgeInsets.only(bottom: 50),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.black,blurRadius: 5
        )
      ]
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(imgPath,fit: BoxFit.fill,),
    ),
  );
}