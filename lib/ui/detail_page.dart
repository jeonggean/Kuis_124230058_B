import 'package:flutter/material.dart';
import 'package:kuis/data/game_data.dart';

class DetailPage extends StatelessWidget {
  final int index;
  const DetailPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail page")),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              gameList[index].gameImg,
              fit: BoxFit.cover, // Mengisi ruang yang tersedia tanpa distorsi
              height: 200, // Atur tinggi gambar agar konsisten
              width: 450,
            ),
            const SizedBox(height: 16),
            Text(
              gameList[index].gameName,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "${gameList[index].gamePublisher}, ${gameList[index].gamePublishDate}",
              style: const TextStyle(fontSize: 12),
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
            Text(
              gameList[index].gameDesc,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
