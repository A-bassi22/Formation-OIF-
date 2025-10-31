import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

// ================== 1. Classe principale ==================
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      home: const PageAccueil(),
    );
  }
}

// ================== 2. Page d'accueil ==================
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.pink,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            Image(
              image: AssetImage('assets/images/pic.jpg'),
              fit: BoxFit.cover,
            ),
            PartieTitre(),
            PartieTexte(),
            PartieIcone(),
            PartieRubrique(),
          ],
        ),
      ),
    );
  }
}

// ================== 3. PartieTitre ==================
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bienvenue au Magazine Infos',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Votre magazine numérique, votre source d’inspiration',
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

// ================== 4. PartieTexte ==================
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: const Text(
        "Magazine Infos est bien plus qu’un simple magazine d’informations. "
        "C’est votre passerelle vers le monde, une source inestimable de "
        "connaissances et d’actualités soigneusement sélectionnées pour vous "
        "éclairer sur les enjeux mondiaux, la culture, la science, la technologie, "
        "et même le divertissement (le jeu).",
        style: TextStyle(fontSize: 14, height: 1.5),
      ),
    );
  }
}

// ================== 5. PartieIcone ==================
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
          // 1er élément : Téléphone
          Column(
            children: const [
              Icon(Icons.call, color: Colors.pink),
              SizedBox(height: 5),
              Text('TEL', style: TextStyle(color: Colors.pink)),
            ],
          ),
          // 2e élément : Email
          Column(
            children: const [
              Icon(Icons.email, color: Colors.pink),
              SizedBox(height: 5),
              Text('MAIL', style: TextStyle(color: Colors.pink)),
            ],
          ),
          // 3e élément : Partage
          Column(
            children: const [
              Icon(Icons.share, color: Colors.pink),
              SizedBox(height: 5),
              Text('PARTAGE', style: TextStyle(color: Colors.pink)),
            ],
          ),
        ],
      ),
    );
  }
}

// ================== 6. PartieRubrique ==================
class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/photo3.jpg',
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/photo2.jpg',
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
