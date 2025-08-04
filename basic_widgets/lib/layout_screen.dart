import 'package:flutter/material.dart';

class LayoutScreen extends StatelessWidget {
  LayoutScreen({super.key});

  final List<String> posts =  [
    ('assets/images/cat1.avif'),
    ('assets/images/cat2.jpg'),
    ('assets/images/cat3.avif'),
    ('assets/images/cat4.jpg'),
    ('assets/images/cat5.avif'),
    ('assets/images/cat6.jpg'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        //Modern AppBar()
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [const Color.fromARGB(255, 252, 158, 220), const Color.fromARGB(226, 204, 186, 252)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        //title: Text("Layout Screen"),
        leading: IconButton(
          icon: const Icon(Icons.menu, size: 30.0, color: Colors.black,),
          onPressed: () {
            print('Menu button pressed');
            //Navigator.pop(context);
          },
        ),

        //Actions
        actions: [
          Stack(
            children: [ 
              //Notification Icon
              IconButton(
                icon: const Icon(Icons.notifications, size: 30.0, color: Colors.black,),
                onPressed: () {
                  print('Notifications button pressed');
                },
              ),
              Positioned(
                right: 8.0,
                top: 8.0,
                child: CircleAvatar(
                  radius: 10.0,
                  backgroundColor: Colors.red,
                  child: const Text(
                    '3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

          // Container for profile
          Container(
            width: double.infinity,
            height: 400.0,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40.0),
                bottomRight: Radius.circular(40.0),
              ),
              gradient: LinearGradient(
                colors: [const Color.fromARGB(255, 252, 158, 220), const Color.fromARGB(226, 204, 186, 252)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
             children: [
                           // User Avatar
            const SizedBox(height: 20.0),
            Center(
              child: Center(
                child: CircleAvatar(
                  radius: 65.0,
                  backgroundColor: const Color.fromARGB(115, 138, 107, 248),
                  child: CircleAvatar(
                    radius: 60.0,
                    backgroundImage: AssetImage('assets/images/cat.png'),
                  ),
                ),
              ),
            ),

            // Full name
            const SizedBox(height: 20.0,),
            const Text(
              "Baboi",
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),

            //Address
            const SizedBox(height: 15.0,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_on, size: 30.0, color: Colors.blue,),
                const SizedBox(width: 15.0,),
                const Text(
                  "Lumpini Phibulsongkram",
                  style: TextStyle(
                    fontSize: 19.0,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                )
              ],
            ),

            //Posts
            const SizedBox(height: 20.0,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Posts Icon
                Column(
                  children: [
                    Text('36', style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    )),
                    const SizedBox(height: 5.0,),
                    Text(
                      'Post',
                      style: TextStyle(
                        fontSize: 16.0,
                        color: const Color.fromARGB(255, 0, 3, 7),
                      ),
                    ),
                  ],
                ),
                //Following
                const SizedBox(width: 30.0,),
                Column(
                  children: [
                    Text('1K' ,style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    )),
                    const SizedBox(height: 5.0,),
                    Text('Following'),
                  ],
                ),
                //Follower
                const SizedBox(width: 30.0,),
                Column(
                  children: [
                    Text('1M' , style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    )),
                    const SizedBox(height: 5.0,),
                    Text('Followers'),
                  ],
                )
              ],
            ),
                //Posts
                const SizedBox(height: 25.0),
              ],
            ),
          ),
          //Photo Gallery
          const SizedBox(height: 25.0),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 12.0),
              child: Text(
                'Photos',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10.0,),
          // GridView for posts
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: SizedBox(
              height: 250,
              child: GridView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: posts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 images per row
                  crossAxisSpacing: 8.0,
                  mainAxisSpacing: 8.0,
                  childAspectRatio: 1,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.asset(
                      posts[index],
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    ),
  );
  }
}