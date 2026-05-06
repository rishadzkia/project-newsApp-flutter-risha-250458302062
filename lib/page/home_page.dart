import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_appgetx/data/article_dummy.dart';
import 'package:news_appgetx/data/category.dart';
import 'package:news_appgetx/main.dart';
import 'package:news_appgetx/widgets/article_tile.dart';
import 'package:news_appgetx/widgets/featured_card.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override 
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  final SearchController = TextEditingController();
  int _pilihindex = 0;

  @override
  void dispose() {
    SearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<String> kategori = dummyKategori;
    final SearchController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'News App',
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_none_rounded),
              tooltip: 'Notifikasi',
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.logout_rounded),
              tooltip: 'Notifikasi',
            ),
          ),
        ],
      ),
      backgroundColor: MainApp.green,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            "Selamat Datang Risha, mau baca apa hari ini?",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: MainApp.beige,
            ),
          ),
          SizedBox(height: 20),
          TextField(
            controller: SearchController,
            decoration: InputDecoration(
              fillColor: MainApp.beige.withValues(alpha: 0.1),
              // Filled =
              filled: true,
              hintText: 'Cari Berita...',
              prefixIcon: Icon(Icons.search_rounded),
              suffixIcon: IconButton(
                onPressed: () {},
                icon: Icon(Icons.tune_rounded),
                tooltip: 'Filter',
              ),
            ),
          ),
          SizedBox(height: 25),
          SizedBox(
            height: 45,
            child: ListView.separated(
              // ListView Separated = Biar bisa setting langsung per item untuk dikasih sesuatu (Jarak. dll.)
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final bool isSelected = _pilihindex == index;
                return FilterChip(
                  selected: isSelected,
                  label: Text(
                    kategori[index],
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  onSelected: (selected) {
                    setState(() {
                      _pilihindex = index;
                    });
                  },
                  showCheckmark: false,
                  selectedColor: MainApp.green,
                  labelStyle: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isSelected
                        ? Color(0XFFFFCFCF)
                        : const Color.fromARGB(
                            255,
                            7,
                            43,
                            10,
                          ).withValues(alpha: 0.5),
                  ),
                  side: BorderSide(color: MainApp.green.withValues(alpha: 0.1)),
                  backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                );
              },
              separatorBuilder: (context, index) => SizedBox(width: 12),
              itemCount: kategori.length,
            ),
          ),
          SizedBox(height: 18),
          FeaturedCard(
            title: 'Berita terkini',
            subtittle: 'Berita terbaru dan paling populer',
            onTap: () {},
          ),
          SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Terbaru",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: MainApp.beige,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Lihat Semua ->",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: MainApp.beige,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              final article = dummyArticle[index];
              return ArticleGridCard(article: article, onTap: () {
                Navigator.of(context).push(MaterialPageRoute<void>(builder: (context) => ));
              });
            },
          ),
        ],
      ),
    );
  }
}
