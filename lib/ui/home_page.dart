import 'package:flutter/material.dart';
import 'package:kuis/data/game_data.dart';
import 'package:kuis/ui/detail_page.dart';

class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String search = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 60,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome,',
              style: const TextStyle(
                fontSize: 16,
                color: Color.fromARGB(255, 0, 0, 0),
                fontFamily: 'Poppins',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              ' ${widget.username}',
              style: TextStyle(
                fontSize: 12,
                color: Color.fromARGB(255, 0, 0, 0),
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: TextFormField(
                enabled: true,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search),
                  contentPadding: EdgeInsets.all(8.0),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                    borderSide: BorderSide(color: Colors.cyan),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                    borderSide: BorderSide(color: Colors.cyan),
                  ),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: 2),
            Padding(
              padding: const EdgeInsets.all(20),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  return _gameStore(context, index);
                },
                //menghitung ada berapa item di gamelist nya
                itemCount: gameList.length, //
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _gameStore(context, int index) {
    //inkwell supaya gridnya linkable
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return DetailPage(index: index);
            },
          ),
        );
      },
      child: Container(
        width: 250,
        height: 300,
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color.fromARGB(240, 255, 255, 255),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(
                240,
                174,
                169,
                138,
              ), // Warna bayangan transparan
              spreadRadius: 1, // Seberapa luas bayangan menyebar
              blurRadius: 5, // Seberapa buram bayangan
              offset: const Offset(0, 3), // Posisi bayangan (x, y)
            ),
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                child: Image.asset(
                  gameList[index].gameImg,
                  fit: BoxFit
                      .cover, // Mengisi ruang yang tersedia tanpa distorsi
                  height: 100, // Atur tinggi gambar agar konsisten
                  width: 350,
                ),
              ),
            ),
            // Tambahkan padding untuk konten di bawah gambar
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    gameList[index].gameName,
                    style: const TextStyle(fontSize: 12),
                    maxLines: 1, // Agar nama tidak melebihi satu baris
                    overflow: TextOverflow
                        .ellipsis, // Tambahin ... jika terlalu panjang
                  ),
                  Text(
                    "${gameList[index].gamePublisher}, ${gameList[index].gamePublishDate}",
                    style: const TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    gameList[index].gameDesc,
                    style: const TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontSize: 12,
                    ),
                    maxLines: 3, // Agar nama tidak melebihi satu baris
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.favorite),
                      Text(
                        "${gameList[index].totalLike}",
                        style: const TextStyle(
                          color: Color.fromARGB(255, 0, 0, 0),
                          fontSize: 12,
                        ),
                        maxLines: 3, // Agar nama tidak melebihi satu baris
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
