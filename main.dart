import 'package:flutter/material.dart';

void main() {
  runApp(VizagVoyagerApp());
}

class VizagVoyagerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vizag Voyager',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<Mood> moods = [
    Mood('Serene Soul', Icons.beach_access, Colors.blue),
    Mood('Adventure Seeker', Icons.landscape, Colors.green),
    Mood('Culture Explorer', Icons.museum, Colors.orange),
    Mood('Foodie Mode', Icons.restaurant, Colors.red),
    Mood('Instagram Worthy', Icons.photo_camera, Colors.purple),
  ];

  final List<Place> featuredPlaces = [
    Place(
      'RK Beach', 
      'https://media-cdn.tripadvisor.com/media/photo-s/19/16/58/5e/sunset-view-in-rk-beach.jpg', 
      'Popular beach with golden sands', 
      'Beach', 
      4.5
    ),
    Place(
      'Kailasagiri', 
      'https://www.yovizag.com/wp-content/uploads/2025/03/Copy-of-Copy-of-FB-For-Yo-Vizag-94.jpg', 
      'Hilltop park with panoramic views', 
      'Park', 
      4.7
    ),
    Place(
      'Submarine Museum', 
      'https://bookosmia.com/wp-content/uploads/2023/02/IMG_2681.jpg', 
      'INS Kursura submarine museum', 
      'Museum', 
      4.6
    ),
    Place(
      'Thotlakonda', 
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRLTS1Qu82aiqHs3Nhox03IyqWnXbMJjC7KQw&s', 
      'Ancient Buddhist complex', 
      'Historical', 
      4.4
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            flexibleSpace: FlexibleSpaceBar(
              title: Text('Vizag Voyager'),
              background: Image.network(
                'https://i.ytimg.com/vi/0r2FA3rKq88/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLCJNi6mss8NmHcQNL-1F7bhC6M0Pw',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.blue,
                    child: Icon(Icons.landscape, size: 80, color: Colors.white),
                  );
                },
              ),
            ),
          ),
          
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'How are you feeling today?',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Container(
                    height: 105, 
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: moods.length,
                      itemBuilder: (context, index) {
                        return MoodCard(mood: moods[index]);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Featured Places',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          
          SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8.0,
              mainAxisSpacing: 8.0,
              childAspectRatio: 0.8,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return PlaceCard(place: featuredPlaces[index]);
              },
              childCount: featuredPlaces.length,
            ),
          ),
        ],
      ),
    );
  }
}

class Mood {
  final String name;
  final IconData icon;
  final Color color;

  Mood(this.name, this.icon, this.color);
}

class Place {
  final String name;
  final String image;
  final String description;
  final String category;
  final double rating;

  Place(this.name, this.image, this.description, this.category, this.rating);
}

class MoodCard extends StatelessWidget {
  final Mood mood;

  const MoodCard({Key? key, required this.mood}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (mood.name == 'Serene Soul') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => BeachesScreen()));
        } else if (mood.name == 'Foodie Mode') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => FoodScreen()));
        } else if (mood.name == 'Adventure Seeker') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => AdventureScreen()));
        } else if (mood.name == 'Culture Explorer') {
          Navigator.push(context, MaterialPageRoute(builder: (context) => CultureScreen()));
        }
      },
      child: Container(
        width: 80,
        margin: EdgeInsets.only(right: 12),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: mood.color.withAlpha(50),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: mood.color, width: 2),
              ),
              child: Icon(mood.icon, color: mood.color, size: 30),
            ),
            SizedBox(height: 8),
            Text(
              mood.name,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}

class PlaceCard extends StatelessWidget {
  final Place place;

  const PlaceCard({Key? key, required this.place}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Image.network(
              place.image,
              fit: BoxFit.cover,
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: Icon(Icons.photo, size: 40, color: Colors.grey[600]),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: Colors.grey[300],
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place.name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text(
                  place.description,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 16),
                    SizedBox(width: 4),
                    Text(place.rating.toString()),
                    Spacer(),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.blue.withAlpha(30),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        place.category,
                        style: TextStyle(fontSize: 10, color: Colors.blue[800]),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BeachesScreen extends StatelessWidget {
  final List<String> beaches = [
    'Ramakrishna Beach',
    'Rushikonda Beach',
    'Yarada Beach',
    'Bheemili Beach',
    'Lawson\'s Bay Beach',
    'Tenneti Park Beach',
    'Sagar Nagar Beach',
    'Mangamaripeta Beach',
    'Appikonda Beach',
    'Thotlakonda Beach'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Serene Soul - Beaches'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Beautiful Beaches of Vizag',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: beaches.map((beach) {
                return FloatingCard(text: beach);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class AdventureScreen extends StatelessWidget {
  final List<String> activities = [
    'Surfing in Rushikonda',
    'Viswanath Sports Club',
    'Fun activities in Kailasgiri',
    'Paragliding at Yarada',
    'Water Sports at RK Beach',
    'Trekking at Kambalakonda',
    'Rock Climbing at Simhachalam',
    'Jet Skiing at Rushikonda'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Adventure Seeker - Activities'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Thrilling Adventures in Vizag',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: activities.map((activity) {
                return FloatingCard(text: activity, color: Colors.green);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class CultureScreen extends StatelessWidget {
  final List<String> culturalPlaces = [
    'Simhachalam Temple: 11th-century temple with stunning architecture',
    'Ross Hill Church: Notable religious landmark',
    'Bheemili Beach: Historical significance with culture',
    'Visakha Museum: Art and history of the region',
    'Victory at Sea War Memorial: Naval achievements memorial',
    'Sankaram: Important Buddhist historical site',
    'INS Kursura Submarine Museum',
    'Thotlakonda Buddhist Complex'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Culture Explorer - Heritage Sites'),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cultural Heritage of Vizag',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: culturalPlaces.map((place) {
                return FloatingCard(text: place, color: Colors.orange);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class FoodScreen extends StatelessWidget {
  final List<String> restaurants = [
    'The Square: Continental and North Indian',
    'WelcomCafe Oceanic: Seafood and Oriental',
    'Dakshin: South Indian Seafood',
    'Mekong-Pan Asian Restaurant: Chinese & Japanese',
    'Kai: Chinese and Japanese',
    'Zaffran: North Indian & Mughlai',
    'Bamboo Bay: North Indian & Andhra',
    'R&G - Hotel GreenPark: Indian & International',
    'Barbeque Nation: Barbecue Buffet'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Foodie Mode - Restaurants'),
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Best Restaurants in Vizag',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: restaurants.map((restaurant) {
                return FloatingCard(text: restaurant, color: Colors.red);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class FloatingCard extends StatelessWidget {
  final String text;
  final Color color;

  const FloatingCard({Key? key, required this.text, this.color = Colors.blue}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color textColor;
    if (color == Colors.blue) {
      textColor = Colors.blue.shade800;
    } else if (color == Colors.green) {
      textColor = Colors.green.shade800;
    } else if (color == Colors.orange) {
      textColor = Colors.orange.shade800;
    } else if (color == Colors.red) {
      textColor = Colors.red.shade800;
    } else {
      textColor = Colors.purple.shade800;
    }

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withAlpha(50),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withAlpha(150), width: 1),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
