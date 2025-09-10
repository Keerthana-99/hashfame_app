import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:hashfame_app/PostView/controller/singlepost_controller.dart';

class MarketplaceDetailPage extends StatefulWidget {
  const MarketplaceDetailPage({super.key});

  @override
  State<MarketplaceDetailPage> createState() => _MarketplaceDetailPageState();
}

class _MarketplaceDetailPageState extends State<MarketplaceDetailPage> {
  @override
  void initState() {
    super.initState();
    // Initialize the controller and fetch data
    Get.put<SinglepostController>(SinglepostController());
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SinglepostController>(builder: (controller) {
      return Scaffold(
       appBar: AppBar(

          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.redAccent, size: 28),
                    onPressed: () {
                      // delete action
                    },
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 35,
                    width: 35,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFFF9800), Color(0xFFF44336)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: IconButton(
                        icon: Icon(Icons.share, color: Colors.white, size: 20),
                        onPressed: () {
                          // share action
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
       ),
        body: SingleChildScrollView(
         
          child: Column(
            children: [
              Column(children: [
                Container(
                    width: double.infinity,
                    color: Colors.blueAccent.withValues(alpha: 0.1),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundImage: NetworkImage(
                                'https://randomuser.me/api/portraits/men/31.jpg'),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Angel Rosser',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Senior Sales Manager',
                                  style: TextStyle(fontSize: 14, color: Colors.grey),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 2),
                                Row(
                                  children: [
                                    Icon(Icons.work, size: 14, color: Colors.grey),
                                    Text(
                                      ' Meesho',
                                      style: TextStyle(fontSize: 14, color: Colors.grey),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                                
                              ],
                            ),
                          ),
                          Text(
                                  '1d ago',
                                  style: TextStyle(fontSize: 12, color: Colors.grey),
                                ),
                        ],
                      ),
                    ),
                  ),
              ],),
              Padding(
                 padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Header
                    
                   
                
                    // Request Info Box
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.campaign, color: Color(0xFFFF3D36)),
                            SizedBox(width: 8),
                            Text(
                              'Looking for Influencer marketing agency',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                       
                      ],
                    ),
                    Divider(),
                    SizedBox(height: 20),
                
                    // ...your previous Divider(),
                const Text(
                  'Highlights',
                  style: TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
                      decoration: BoxDecoration(
                         color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: const [
                Icon(Icons.currency_rupee_rounded, size: 18, color: Colors.black54),
                SizedBox(width: 5),
                Text(
                  "Budget: 1,45,000",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: const [
                Icon(Icons.campaign_outlined, size: 18, color: Colors.black54),
                SizedBox(width: 5),
                Text(
                  "Brand: Swiggy",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                
                    // Details Section
                    Text(
                      'Budget: ₹1,50,000',
                      style: TextStyle( fontSize: 14),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Brand: WanderFit Luggage',
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Location: Goa & Kerala',
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Type: Lifestyle & Adventure travel content with a focus on young, urban audiences',
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Language: English and Hindi',
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Looking for a travel influencer who can showcase our premium luggage line in scenic beach and nature destinations. Content should emphasize ease of travel and durability of the product.',
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(height: 20),
                
                    // Share buttons
                    Row(
                      children: [
                        // Make sure assets are registered in pubspec.yaml
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green.shade100,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/whatsapp.png',
                                  height: 22,
                                  errorBuilder: (context, error, stackTrace) => Icon(Icons.error, color: Colors.red),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Share via WhatsApp',
                                  style: TextStyle(color: Colors.black, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue[100],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/linkedin_icon.png',
                                  height: 22,
                                  errorBuilder: (context, error, stackTrace) => Icon(Icons.error, color: Colors.red),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Share on LinkedIn',
                                  style: TextStyle(color: Colors.black, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                
                    
                  // Place this below your "Key Highlighted Details" Text
                
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left column
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                _Detail("Category", "Lifestyle, Fashion"),
                SizedBox(height: 16),
                _Detail("Language", "Hindi, Kannada, Malayalam,\nTamil & Telugu"),
                SizedBox(height: 16),
                _Detail("Required count", "15 - 20"),
                SizedBox(height: 16),
                _Detail("Brand collab with", "Swiggy"),
                        ],
                      ),
                    ),
                    SizedBox(width: 20),
                    // Right column
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                _Detail("Platform", "Instagram, Youtube"),
                SizedBox(height: 16),
                _Detail("Location", "Bangalore, Tamilnadu, Kerala & Goa"),
                SizedBox(height: 16),
                _Detail("Our Budget", "₹1,45,000"),
                SizedBox(height: 16),
                _FollowersDetail(),
                        ],
                      ),
                    ),
                  ],
                ),
                
                    SizedBox(height: 20),
                
                    // Edit and Close buttons
                   
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () { /* Edit action */ },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Color(0xFFFF3D36),
                    side: BorderSide(color: Color(0xFFFF3D36), width: 1.2),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text(
                    "Edit",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: ElevatedButton(
                  onPressed: () { /* Close action */ },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF3D36),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  child: const Text("Close"),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget buildHighlightRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey.shade700),
          SizedBox(width: 8),
          Text(
            '$title: ',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  final String title;
  final String value;
  const _Detail(this.title, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.black,
            fontSize: 13,
          ),
        ),
        SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            color: Color(0xFFB6B6B6).withValues(alpha: 1.0),
            fontWeight: FontWeight.w500,
            fontSize: 13,
            height: 1.34,
          ),
        ),
      ],
    );
  }
}

class _FollowersDetail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Required followers",
          style: TextStyle(
            color: Color(0xFF858585),
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        SizedBox(height: 2),
        Row(
          children: [
            Icon(FontAwesomeIcons.instagram, size: 16, color: Color(0xFFC8C8C8)),
            SizedBox(width: 3),
            Text(
              "500k -1M+",
              style: TextStyle(
                color: Color(0xFFB6B6B6),
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ],
        ),
        SizedBox(height: 3),
        Row(
          children: [
            Icon(FontAwesomeIcons.youtube, size: 16, color: Color(0xFFC8C8C8)),
            SizedBox(width: 3),
            Text(
              "500k -1M+",
              style: TextStyle(
                color: Color(0xFFB6B6B6),
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
