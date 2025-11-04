import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:indian_recipes/recipe_adapter.dart';
import 'package:indian_recipes/widgets/recipe_card.dart';

import 'modals/recipe_modal.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    // Register the Recipe adapter
    Hive.registerAdapter(RecipeAdapter());
    // Initialize Hive and open the box (as per your initial code)
    await Hive.initFlutter();
    await Hive.openBox<Recipe>('recipesBox');
    runApp(const MyApp());
  } catch (e) {
    print('Error initializing Hive: ..........................$e');
    // runApp(ErrorApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Indian Recipes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Indian Recipes'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _searchController = TextEditingController();
  late Box<Recipe> _recipeBox;
  List<Recipe> _recipes = [];
  List<Recipe> _filteredRecipes = [];
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();


  @override
  void initState() {
    super.initState();
    _recipeBox = Hive.box<Recipe>('recipesBox');
    _loadRecipes();
    _searchController.addListener(_filterRecipes);
    _initializeData(); // Initialize with default recipes if empty
  }

  Future<void> _initializeData() async {
    if (_recipeBox.isEmpty) {
      final initialRecipes = [
        Recipe(title: 'Nashta', imagePath: 'assets/images/img1.jpg'),
        Recipe(title: 'Paratha', imagePath: 'assets/images/img1.jpg'),
        Recipe(title: 'Sabji', imagePath: 'assets/images/img1.jpg'),
        Recipe(title: 'Roti', imagePath: 'assets/images/img1.jpg'),
        Recipe(title: 'Pulao', imagePath: 'assets/images/img1.jpg'),
        Recipe(title: 'Dal', imagePath: 'assets/images/img1.jpg'),
        Recipe(
          title: 'South Indian Recipes',
          imagePath: 'assets/images/img1.jpg',
        ),
        Recipe(title: 'Gujarati Recipes', imagePath: 'assets/images/img1.jpg'),
      ];
      await _recipeBox.addAll(initialRecipes);
      _loadRecipes();
    }
  }

  void _loadRecipes() {
    setState(() {
      _recipes = _recipeBox.values.toList();
      _filteredRecipes = List.from(_recipes);
    });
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
      key: _scaffoldKey,
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.orange),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context); // Close drawer
              },
            ),
            ListTile(
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context); // Close drawer
              },
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFFFD700), Color(0xFFFF4500)],
              ),
            ),
          ),
          Column(
            children: [
              Container(
                height: 120,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/img1.jpg'),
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
                        IconButton(
                          icon: const Icon(Icons.menu, color: Colors.white, size: 30),
                          onPressed: () {
                            _scaffoldKey.currentState?.openDrawer();
                            print("click drawwer-----------------");// Open drawer
                          },
                        ),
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
              Expanded(
                child:
                    _filteredRecipes.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : GridView.builder(
                          padding: const EdgeInsets.all(8.0),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 8.0,
                                mainAxisSpacing: 8.0,
                              ),
                          itemCount: _filteredRecipes.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(
                                //     builder:
                                //         (context) => RecipeDetailScreen(recipe: _filteredRecipes[index],),
                                //   ),
                                // );
                              },
                              child: RecipeCard(
                                recipe: _filteredRecipes[index],
                              ),
                            );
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
