import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RecipesHomePage extends StatefulWidget {
  @override
  State<RecipesHomePage> createState() => _RecipesHomePageState();
}

class _RecipesHomePageState extends State<RecipesHomePage> {
  final TextEditingController _searchController = TextEditingController();

  List<Recipe> _recipes = [
    Recipe(title: 'नाश्ता', imagePath: 'assets/samosa.jpg'),
    Recipe(title: 'पराठा', imagePath: 'assets/paratha.jpg'),
    Recipe(title: 'सवजी', imagePath: 'assets/thali_full.jpg'),
    Recipe(title: 'रोटी', imagePath: 'assets/roti.jpg'),
    Recipe(title: 'पुलाव', imagePath: 'assets/pulav.jpg'),
    Recipe(title: 'सबजी', imagePath: 'assets/sabji.jpg'),
    Recipe(title: 'दक्षिण भारतीय रेसिपी', imagePath: 'assets/south_indian.jpg'),
    Recipe(title: 'गुजराती रेसिपी', imagePath: 'assets/gujarati.jpg'),
  ];

  List<Recipe> _filteredRecipes = [];

  @override
  void initState() {
    super.initState();
    _filteredRecipes = _recipes; // Initialize with all recipes
    _searchController.addListener(_filterRecipes);
  }

  void _filterRecipes() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredRecipes =
          _recipes.where((recipe) {
            return recipe.title.toLowerCase().contains(query);
          }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFFFD700), Color(0xFFFF4500)],
              ),
            ),
          ),
          // Main content
          Column(
            children: [
              // Header with search bar
              Container(
                height: 120, // Increased height for search bar
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/thali.jpg'),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black26,
                      BlendMode.darken,
                    ),
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        const Icon(Icons.menu, color: Colors.white, size: 30),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: 'रेसिपी खोजें...',
                              hintStyle: const TextStyle(color: Colors.white70),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.2),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                              prefixIcon: const Icon(
                                Icons.search,
                                color: Colors.white,
                              ),
                            ),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Recipe grid or list based on search
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(8.0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8.0,
                    mainAxisSpacing: 8.0,
                  ),
                  itemCount: _filteredRecipes.length,
                  itemBuilder: (context, index) {
                    return RecipeCard(recipe: _filteredRecipes[index]);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Recipe {
  final String title;
  final String imagePath;

  Recipe({required this.title, required this.imagePath});
}

class RecipeCard extends StatelessWidget {
  final Recipe recipe;

  const RecipeCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withOpacity(0.9),
      elevation: 4,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child: Image.asset(recipe.imagePath, fit: BoxFit.cover)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              recipe.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
