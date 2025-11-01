// main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Magazine Infos',
      home: const PageAccueil(),
    );
  }
}

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            debugPrint('Menu cliqué !');
          },
        ),
        title: const Text(
          'Magazine Infos',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              debugPrint('Recherche cliquée !');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            // 🖼️ Image principale pleine largeur
            Image(
              image: AssetImage('assets/images/imag.jpeg'),
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),

            // Widgets du corps
            PartieTitre(),
            PartieTexte(),
            PartieIcone(),
            PartieRubrique(),
          ],
        ),
      ),

      // 🔘 Bouton flottant
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          debugPrint('Bouton cliqué !');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tu as cliqué sur le bouton !')),
          );
        },
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.thumb_up, color: Colors.white),
      ),
    );
  }
}

// 🔵 Classe PartieTitre
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Bienvenue au Magazine Infos", // ✅ Nouveau titre
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold, // ✅ En gras
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Votre magazine numérique, votre source d'inspiration", // ✅ Nouveau sous-titre
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// 🔵 Classe PartieTexte
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: const Text(
        "Magazine Infos est un magazine numérique moderne qui informe, "
        "éduque et divertit ses lecteurs à travers des articles variés sur la "
        "technologie, la culture, le sport et bien plus encore. "
        "Découvrez chaque jour des contenus enrichissants et inspirants !",
        textAlign: TextAlign.justify,
        style: TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
      ),
    );
  }
}

// 🔵 Classe PartieIcone
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: const [
              Icon(Icons.phone, color: Colors.pink, size: 28),
              SizedBox(height: 5),
              Text(
                "TEL",
                style: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Column(
            children: const [
              Icon(Icons.email, color: Colors.pink, size: 28),
              SizedBox(height: 5),
              Text(
                "MAIL",
                style: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Column(
            children: const [
              Icon(Icons.share, color: Colors.pink, size: 28),
              SizedBox(height: 5),
              Text(
                "PARTAGE",
                style: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// 🔵 Classe PartieRubrique
class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/presse.jpg',
              width: 140,
              height: 110, // ✅ Taille ajustée
              fit: BoxFit.cover,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/mode.jpg',
              width: 140,
              height: 110, // ✅ Taille ajustée
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
