class FeaturedDish {
  final int id;
  final String name, origin, time, category, img, desc;
  final double rating;
  const FeaturedDish(this.id, this.name, this.origin, this.time, this.rating,
      this.category, this.img, this.desc);
}

class MenuDish {
  final int id;
  final String name, cat, time, img, desc;
  final int price;
  final double rating;
  final bool spicy, veg;
  const MenuDish(this.id, this.name, this.cat, this.price, this.time,
      this.rating, this.spicy, this.veg, this.img, this.desc);
}

class Recipe {
  final int id;
  final String name, author, country, time, difficulty, img;
  final int servings;
  final double rating;
  final List<String> tags, ingredients, steps;
  const Recipe(this.id, this.name, this.author, this.country, this.time,
      this.servings, this.difficulty, this.rating, this.img, this.tags,
      this.ingredients, this.steps);
}

class Chef {
  final int id;
  final String name, title, origin, specialty, img, bio;
  final int years, stars;
  final List<String> achievements, dishes;
  const Chef(this.id, this.name, this.title, this.origin, this.years,
      this.stars, this.specialty, this.img, this.bio, this.achievements,
      this.dishes);
}
