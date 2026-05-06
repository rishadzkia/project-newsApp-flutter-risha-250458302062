import 'package:flutter/material.dart';
import 'package:news_appgetx/main.dart';
import 'package:news_appgetx/page/home_page.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  static const Duration splashDuration = Duration(seconds: 3);

  Future<void> _Next() async {
    await Future<void>.delayed(splashDuration);
    // Kalo masih di halamn itu, lanjut ke halaman berikutnya, kalo udah ga ada, jangan lanjut
    if (!mounted) return;

    // Nambah page baru, hapus page sebelumnya, jadi ga bisa balik lagi ke halaman splash screen
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (context) => HomePageScreen()),
    );
  }

  // InitState adalah sesuatu yang pertama kali dijalankan ketika page dibuka atau diakses
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _Next();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      // SafeArea itu dipake kalau misalnya di page nya gak pake appbar tapi gausah pake safearea
      body: SafeArea(
        child: Center(
          // ClipRRect = Buat ngasih border radius ke image

          // Jadi appbar nya bisa dibuah rounded atau bulat

          // Intinya gak akan nabrak jadi aman, atau pake appbar tapi gausah pake safearea
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/logopaint.jpg',
              width: 160,
              height: 160,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    color: MainApp.green.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Icon(
                    Icons.newspaper_rounded,
                    size: 65,
                    color: MainApp.green,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
