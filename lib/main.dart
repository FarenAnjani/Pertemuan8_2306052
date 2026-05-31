import 'package:flutter/material.dart';
import 'models/post_model.dart'; //
import 'services/post_service.dart'; //
import 'photo_page.dart'; // Import halaman foto baru

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pertemuan 8 - Consume API',
      home: PostPage(), //
    );
  }
}

class PostPage extends StatefulWidget{
  @override
  State<PostPage> createState()=> _PostPageState(); //
}

class _PostPageState extends State<PostPage>{
  late Future<List<PostModel>> futurePost; //

  @override
  void initState(){
    super.initState(); //
    futurePost = PostService.getPosts(); //
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Postingan", //
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold // Diperbaiki dari .bold agar bisa compile
          ),
        ),
        backgroundColor: Colors.blue, //
      ),
      body: FutureBuilder(
        future: futurePost, //
        builder: (context, snapshot) {
          if (snapshot.hasData) { //
            final posts = snapshot.data!; //
            return ListView.builder(
              padding: const EdgeInsets.all(8), // Style tambahan halaman post
              itemCount: posts.length, //
              itemBuilder:(context, index) {
                final post = posts[index]; //
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6), // Style tambahan
                  elevation: 2, // Style tambahan
                  child: Padding(
                    padding: const EdgeInsets.all(12.0), // Style tambahan
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start, // Diperbaiki dari .start agar bisa compile
                      children: [
                        Text(post.title, //
                          style: TextStyle(
                            fontWeight: FontWeight.bold, // Diperbaiki dari .bold agar bisa compile
                            fontSize: 16,
                            color: Colors.blueAccent,
                          ),
                        ),
                        const SizedBox(height: 6), // Style tambahan
                        Text(post.body) //
                      ],
                    ),
                  ),
                );
              },
            );
          }
          else if (snapshot.hasError) { //
            return Center(child: Text('Error: ${snapshot.error}')); //
          }
          else{
            return Center(child: CircularProgressIndicator()); //
          }
        }
      ),
      // Tambah Button Navigasi di bagian bawah tanpa mengubah kode di atas
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.blue,
        onTap: (index) {
          if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const PhotoPage()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Postingan'),
          BottomNavigationBarItem(icon: Icon(Icons.image), label: 'Foto'),
        ],
      ),
    );
  }
}