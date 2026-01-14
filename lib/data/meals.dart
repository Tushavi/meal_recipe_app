import 'package:meal_recipe_app/models/meals_model.dart';

const List<MealsModel> mealsList = [
  // ================= SOUTH INDIAN (c1) =================
  MealsModel(
    id: 'm1',
    category: ['c1'],
    title: 'Masala Dosa',
    imageURL:
        'https://www.cookwithmanali.com/wp-content/uploads/2020/05/Masala-Dosa-1014x1536.jpg',
    ingredients: [
      'Rice batter',
      'Urad dal',
      'Potatoes',
      'Onion',
      'Mustard seeds',
      'Curry leaves',
    ],
    steps: [
      'Prepare dosa batter and ferment overnight',
      'Cook potato masala',
      'Spread batter on hot pan',
      'Add filling and fold',
    ],
    duration: 30,
    complexity: Complexity.challenging,
    affordability: Affordability.affordable,
    isGlutenFree: true,
    isLactoseFree: true,
    isVegan: true,
    isVegetarian: true,
  ),

  MealsModel(
    id: 'm2',
    category: ['c1'],
    title: 'Idli Sambar',
    imageURL:
        'https://shwetainthekitchen.com/wp-content/uploads/2022/01/Idli-Sambar.jpg',
    ingredients: [
      'Idli batter',
      'Toor dal',
      'Mixed vegetables',
      'Tamarind',
      'Spices',
    ],
    steps: [
      'Steam idlis',
      'Cook dal and vegetables',
      'Prepare sambar',
      'Serve hot',
    ],
    duration: 25,
    complexity: Complexity.simple,
    affordability: Affordability.affordable,
    isGlutenFree: true,
    isLactoseFree: true,
    isVegan: true,
    isVegetarian: true,
  ),

  // ================= NORTH INDIAN (c2) =================
  MealsModel(
    id: 'm3',
    category: ['c2'],
    title: 'Butter Chicken',
    imageURL:
        'https://www.budgetbytes.com/wp-content/uploads/2025/04/Butter_Chicken_V1-1152x1536.jpg',
    ingredients: ['Chicken', 'Butter', 'Tomato puree', 'Cream', 'Spices'],
    steps: ['Marinate chicken', 'Cook gravy', 'Add chicken and simmer'],
    duration: 45,
    complexity: Complexity.challenging,
    affordability: Affordability.pricey,
    isGlutenFree: true,
    isLactoseFree: false,
    isVegan: false,
    isVegetarian: false,
  ),

  MealsModel(
    id: 'm4',
    category: ['c2', 'c8'], // North Indian + Rajasthani
    title: 'Dal Baati Churma',
    imageURL:
        'https://img-cdn.publive.online/fit-in/1280x960/filters:format(webp)/sanjeev-kapoor/media/media_files/4vWdXREXITODyLjtPAKy.jpg',
    ingredients: ['Wheat flour', 'Mixed lentils', 'Ghee', 'Jaggery'],
    steps: ['Bake baati', 'Prepare dal', 'Crush baati with ghee and jaggery'],
    duration: 50,
    complexity: Complexity.hard,
    affordability: Affordability.affordable,
    isGlutenFree: false,
    isLactoseFree: false,
    isVegan: false,
    isVegetarian: true,
  ),

  // ================= ITALIAN (c3) =================
  MealsModel(
    id: 'm5',
    category: ['c3'],
    title: 'Margherita Pizza',
    imageURL:
        'https://cookieandkate.com/images/2021/07/margherita-pizza-recipe-1-2.jpg',
    ingredients: ['Pizza dough', 'Tomato sauce', 'Mozzarella', 'Basil'],
    steps: ['Prepare dough', 'Add toppings', 'Bake in oven'],
    duration: 40,
    complexity: Complexity.challenging,
    affordability: Affordability.pricey,
    isGlutenFree: false,
    isLactoseFree: false,
    isVegan: false,
    isVegetarian: true,
  ),

  MealsModel(
    id: 'm6',
    category: ['c3', 'c6'], // Italian + French
    title: 'Creamy Mushroom Pasta',
    imageURL:
        'https://www.saltandlavender.com/wp-content/uploads/2018/10/creamy-mushroom-pasta-recipe-8-1200x1800.jpg',
    ingredients: ['Pasta', 'Mushrooms', 'Cream', 'Garlic'],
    steps: ['Boil pasta', 'Cook sauce', 'Mix and serve'],
    duration: 25,
    complexity: Complexity.simple,
    affordability: Affordability.affordable,
    isGlutenFree: false,
    isLactoseFree: false,
    isVegan: false,
    isVegetarian: true,
  ),

  // ================= CHINESE (c4) =================
  MealsModel(
    id: 'm7',
    category: ['c4'],
    title: 'Veg Hakka Noodles',
    imageURL:
        'https://www.cookwithmanali.com/wp-content/uploads/2014/11/Hakka-Noodles-1.jpg',
    ingredients: ['Noodles', 'Vegetables', 'Soy sauce', 'Garlic'],
    steps: ['Boil noodles', 'Stir fry vegetables', 'Mix sauces and noodles'],
    duration: 20,
    complexity: Complexity.simple,
    affordability: Affordability.affordable,
    isGlutenFree: false,
    isLactoseFree: true,
    isVegan: true,
    isVegetarian: true,
  ),

  MealsModel(
    id: 'm8',
    category: ['c4', 'c5'], // Chinese + Japanese
    title: 'Chicken Fried Rice',
    imageURL:
        'https://www.recipetineats.com/tachyon/2019/09/Chicken-fried-rice-copy.jpg',
    ingredients: ['Rice', 'Chicken', 'Eggs', 'Soy sauce'],
    steps: ['Cook rice', 'Stir fry chicken', 'Mix everything together'],
    duration: 25,
    complexity: Complexity.simple,
    affordability: Affordability.affordable,
    isGlutenFree: true,
    isLactoseFree: true,
    isVegan: false,
    isVegetarian: false,
  ),

  // ================= JAPANESE (c5) =================
  MealsModel(
    id: 'm9',
    category: ['c5'],
    title: 'Vegetable Sushi',
    imageURL:
        'https://www.cookwithmanali.com/wp-content/uploads/2021/04/Vegan-Sushi-1014x1536.jpg',
    ingredients: ['Sushi rice', 'Nori', 'Avocado', 'Cucumber'],
    steps: ['Prepare rice', 'Assemble sushi', 'Roll and cut'],
    duration: 35,
    complexity: Complexity.challenging,
    affordability: Affordability.pricey,
    isGlutenFree: true,
    isLactoseFree: true,
    isVegan: true,
    isVegetarian: true,
  ),

  MealsModel(
    id: 'm10',
    category: ['c5'],
    title: 'Ramen Bowl',
    imageURL:
        'https://www.killingthyme.net/wp-content/uploads/2015/10/homemade-ramen-bowls-01.jpg',
    ingredients: ['Noodles', 'Broth', 'Egg', 'Vegetables'],
    steps: ['Prepare broth', 'Cook noodles', 'Assemble bowl'],
    duration: 40,
    complexity: Complexity.hard,
    affordability: Affordability.pricey,
    isGlutenFree: false,
    isLactoseFree: true,
    isVegan: false,
    isVegetarian: false,
  ),

  // ================= MAHARASHTRIAN (c7) =================
  MealsModel(
    id: 'm11',
    category: ['c7'],
    title: 'Vada Pav',
    imageURL:
        'https://www.cookwithmanali.com/wp-content/uploads/2018/04/Vada-Pav-1014x1536.jpg',
    ingredients: ['Potatoes', 'Pav', 'Chutney', 'Spices'],
    steps: ['Prepare vada', 'Fry vada', 'Assemble pav'],
    duration: 20,
    complexity: Complexity.simple,
    affordability: Affordability.affordable,
    isGlutenFree: false,
    isLactoseFree: true,
    isVegan: true,
    isVegetarian: true,
  ),

  MealsModel(
    id: 'm12',
    category: ['c7'],
    title: 'Misal Pav',
    imageURL:
        'https://ministryofcurry.com/wp-content/uploads/2019/10/misal-pav-5.jpg',
    ingredients: ['Sprouts', 'Spices', 'Pav', 'Farsan'],
    steps: ['Cook sprouts curry', 'Add farsan', 'Serve with pav'],
    duration: 35,
    complexity: Complexity.challenging,
    affordability: Affordability.affordable,
    isGlutenFree: false,
    isLactoseFree: true,
    isVegan: true,
    isVegetarian: true,
  ),

  // ================= RAJASTHANI (c8) =================
  MealsModel(
    id: 'm13',
    category: ['c8'],
    title: 'Gatte ki Sabzi',
    imageURL:
        'https://www.nehascookbook.com/wp-content/uploads/2022/10/Gatta-curry-WS.jpg',
    ingredients: ['Besan', 'Yogurt', 'Spices'],
    steps: ['Prepare gatte', 'Cook curry', 'Combine and simmer'],
    duration: 40,
    complexity: Complexity.challenging,
    affordability: Affordability.affordable,
    isGlutenFree: true,
    isLactoseFree: false,
    isVegan: false,
    isVegetarian: true,
  ),

  MealsModel(
    id: 'm14',
    category: ['c8'],
    title: 'Ker Sangri',
    imageURL:
        "https://www.whiskaffair.com/wp-content/uploads/2020/09/Ker-Sangri-2-1.jpg",
    ingredients: ['Ker', 'Sangri', 'Spices', 'Oil'],
    steps: ['Soak ker sangri', 'Cook with spices', 'Serve hot'],
    duration: 30,
    complexity: Complexity.simple,
    affordability: Affordability.affordable,
    isGlutenFree: true,
    isLactoseFree: true,
    isVegan: true,
    isVegetarian: true,
  ),
];
