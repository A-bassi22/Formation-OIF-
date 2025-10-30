import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

// ===== 1. Classe principale =====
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

// ===== 2. Page d'accueil =====
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: const Color(0xFFFF449B),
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
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            PartieTitre(),
            SizedBox(height: 15),
            PartieTexte(),
            SizedBox(height: 15),
            PartieIcone(),
            SizedBox(height: 15),
            PartieRubrique(),
          ],
        ),
      ),
    );
  }
}

// ===== 3. PartieTitre =====
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            'assets/images/pic.jpg',
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          'Bienvenue au Magazine Infos',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        const Text(
          'Votre magazine numérique, votre source d’inspiration',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    );
  }
}

// ===== 4. PartieTexte =====
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Magazine Infos est bien plus qu’un simple magazine d’informations. "
      "C’est votre passerelle vers le monde, une source inestimable de connaissances "
      "et d’actualités soigneusement sélectionnées pour vous éclairer sur les enjeux "
      "mondiaux, la culture, la science, la tech, et même le divertissement (le jeu).",
      style: TextStyle(fontSize: 14, height: 1.5),
    );
  }
}

// ===== 5. PartieIcone =====
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        _IconeItem(icon: Icons.call, label: 'TEL'),
        _IconeItem(icon: Icons.email, label: 'MAIL'),
        _IconeItem(icon: Icons.share, label: 'PARTAGE'),
      ],
    );
  }
}

// Widget interne pour simplifier
class _IconeItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _IconeItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.pinkAccent, size: 30),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }
}

// ===== 6. PartieRubrique =====
class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        _MiniImage('assets/images/photo2.jpg'),
        _MiniImage('assets/images/photo3.jpg'),
      ],
    );
  }
}

// Widget interne pour les mini images
class _MiniImage extends StatelessWidget {
  final String chemin;
  const _MiniImage(this.chemin);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        chemin,
        width: 130,
        height: 80,
        fit: BoxFit.cover,
      ),
    );
  }
}
