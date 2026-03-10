import 'package:flutter/material.dart';
import '../models/film.dart';
import '../models/film_data.dart';
import 'detail_film_page.dart';

class DaftarFilmPage extends StatefulWidget {
  const DaftarFilmPage({super.key});

  @override
  State<DaftarFilmPage> createState() => _DaftarFilmPageState();
}

class _DaftarFilmPageState extends State<DaftarFilmPage> {
 
  final Map<String, bool> _ditambahkan = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16213E),
        title: const Row(
          children: [
            Icon(Icons.movie_filter, color: Color(0xFFE94560)),
            SizedBox(width: 8),
            Text(
              'Daftar Film',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white70),
            onPressed: () {
              Navigator.pop(context);
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: daftarFilmData.length,
        itemBuilder: (context, index) {
          final Film film = daftarFilmData[index];
          final bool sudahDitambahkan = _ditambahkan[film.id] ?? false;

          return _buildFilmCard(film, sudahDitambahkan);
        },
      ),
    );
  }

  Widget _buildFilmCard(Film film, bool sudahDitambahkan) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailFilmPage(film: film),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF16213E),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Image.network(
                film.posterUrl,
                width: 100,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 100,
                    height: 150,
                    color: const Color(0xFF0F3460),
                    child: const Icon(Icons.movie, color: Colors.white54, size: 40),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: 100,
                    height: 150,
                    color: const Color(0xFF0F3460),
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFE94560),
                        strokeWidth: 2,
                      ),
                    ),
                  );
                },
              ),
            ),

        
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  
                    Text(
                      film.judul,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),

                    
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, color: Colors.white54, size: 13),
                        const SizedBox(width: 4),
                        Text(
                          '${film.tahun}',
                          style: const TextStyle(color: Colors.white54, fontSize: 13),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),

                    
                    Row(
                      children: [
                        const Icon(Icons.local_movies, color: Colors.white54, size: 13),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            film.genre,
                            style: const TextStyle(color: Colors.white54, fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),

                
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          '${film.rating}/10',
                          style: const TextStyle(
                            color: Colors.amber,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                   
                    OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _ditambahkan[film.id] = !sudahDitambahkan;
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: sudahDitambahkan
                            ? Colors.blue
                            : Colors.white,
                        side: BorderSide(
                          color: sudahDitambahkan ? Colors.blue : Colors.grey.shade600,
                          width: 1.5,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        minimumSize: const Size(0, 32),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            sudahDitambahkan ? Icons.check : Icons.add,
                            size: 14,
                            color: sudahDitambahkan ? Colors.white : Colors.black87,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            sudahDitambahkan ? 'Ditambahkan' : 'Tambahkan ke Daftar',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: sudahDitambahkan ? Colors.white : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
