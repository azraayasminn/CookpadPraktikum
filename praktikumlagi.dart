import 'package:flutter/material.dart';

class CookpadApp extends StatelessWidget {
  const CookpadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cookpad App',
      debugShowCheckedModeBanner: false, //menghilangkan banner debug di pojok kanan atas
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  // Data pencarian populer (basic: pakai List<Map>)
  final List<Map<String, String>> popularSearch = const [
    {
      'title': 'ayam bakar',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4Qh7cio7nK-tISR9G-CibeiIuXqb9KtvvWsRWrQR0ewjx0FMw8hVs6Gk&s=10',
    },
    {
      'title': 'bolu pisang kukus',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQg40fB_1ZDjPjVjDLPZ5UX8oy7yZH6mqGDwpp2R1BnVw&s=10',
    },
    {
      'title': 'capcay', 'color': 'grey',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTeR2Mkt02d8fEJjCIeImVLwcWhkeNQIchRRZUlyhuSQA&s=10',
    },
    {
      'title': 'brownies kukus',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3HcgA08NQ0mLTzBK7fD46IfX-djSLLPHVj5nsfu3Nbp6EMyCs1oZsh0CF&s=10',
    },
    {
      'title': 'soto ayam',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQusE1Ch0HWwktSJLD5CfL-aZBUwfH7Q2KAA6tUl_DmOg&s=10',
    },
    {
      'title': 'nasi goreng jawa',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpnhcPtut84-ETXVFCYi6b7Ok0jFZEt1FZGWkVXFayG5Sdr_u1075pT8E&s=10',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 192, 224, 255),
        toolbarHeight: 50,
        elevation: 0,
        title: Row(
          children: const [
            Icon(Icons.restaurant_menu, color: Color.fromARGB(255, 20, 80, 159), size: 28), //Logo cookpad kiri atas
            SizedBox(width: 8),
            Text(
              'cookpad',
              style: TextStyle(
                color: Color.fromARGB(255, 20, 80, 159),
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
          ],
        ),
        actions: [
          const CircleAvatar(
            radius: 16,
            backgroundColor: Color.fromARGB(255, 20, 80, 159),
            backgroundImage: NetworkImage('https://yt3.googleusercontent.com/eru-eX-tLnngHC4W8fj3T274mcjUPTXk_QBLijhJXuowv6MxibK05n6kiATyEVMJMhErgN5TuiI=s900-c-k-c0x00ffffff-no-rj'),
          ),
          const SizedBox(width: 12),
          Icon(Icons.notifications_none, color: Colors.grey[800]), //icon notif disamping avatar
          const SizedBox(width: 12),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Search bar
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Ketik bahan-bahan...',
              hintStyle: TextStyle(color: Colors.grey[600]),
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[200],
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (value) {
              // opsional: langsung proses tiap kali user ngetik
            },
            onSubmitted: (value) {
              // opsional: proses saat user tekan enter/search di keyboard
            },
          ),

          const SizedBox(height: 30),

          //banner promosi
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTwmp33j1v-wy49kmwTQvECLuuRJ8ApZS9DIqmqO7ZVoA&s=10',
              fit: BoxFit.cover,
              width: double.infinity,
              height: 130,
            ),
          ),
       
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              // Judul "Pencarian Populer"
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Pencarian Populer',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Grid 2 kolom untuk pencarian populer
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: popularSearch.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.3,
                ),
                itemBuilder: (context, index) {
                  final item = popularSearch[index];
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          item['image']!,
                          fit: BoxFit.cover,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.6),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 12,
                          bottom: 12,
                          child: Text(
                            item['title']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}