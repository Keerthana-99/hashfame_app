import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hashfame_app/Marketplace/controller/marketplace_controller.dart';
import 'package:hashfame_app/Marketplace/model/marketplace_model.dart';
import 'package:hashfame_app/PostView/controller/singlepost_controller.dart';
import 'package:hashfame_app/PostView/view/singlepost_view.dart';
import 'package:hashfame_app/common_widget/optionswidget.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Marketplace extends StatefulWidget {
  const Marketplace({super.key});

  @override
  State<Marketplace> createState() => _MarketplaceState();
}

class _MarketplaceState extends State<Marketplace> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialize the controller and fetch data
    Get.put<MarketplaceController>(MarketplaceController());
     Get.put<SinglepostController>(SinglepostController());
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MarketplaceController>(builder: (controller) {
      return GestureDetector(
         onTap: () {
          Get.to(() => MarketplaceDetailPage());
        },
        child: Scaffold(
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black12),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8, right: 8),
                            child: CircleAvatar(
                              radius: 18,
                              child: Icon(Icons.person, color: Colors.black54),
                            ),
                          ),
                          Expanded(
                            child: TextField(
                              controller: _controller,
                              decoration: InputDecoration(
                                hintText: "Type your requirement here . . .",
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(vertical: 14),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              OptionsWidget(),
              Expanded(
                child: Obx(() {
                  List<MarketplaceModel> marketplaceList = controller.marketplaceList;
        
                  if (marketplaceList.isEmpty) {
                    return Center(child: Text("No marketplace requests found."));
                  }
        
                  return ListView.builder(
                    itemCount: marketplaceList.length,
                    itemBuilder: (context, index) {
                      final item = marketplaceList[index];
                      String buildUserInfo(MarketplaceModel item) {
          final designation = item.userDetails?.designation ?? '';
          final company = item.userDetails?.company ?? '';
        
          if (designation.isNotEmpty && company.isNotEmpty) {
            return '$designation at $company';
          } else if (designation.isNotEmpty) {
            return designation;
          } else if (company.isNotEmpty) {
            return company;
          } else {
            return '';
          }
        }
                      return GestureDetector(
                        onTap: () {
                          final controller = Get.find<SinglepostController>();
                          controller.fetchPostDetails(item.idHash);
                          Get.to(() => MarketplaceDetailPage());
                        },
                        child: Stack(
                                  children: [
                                    Card(
                                  margin: EdgeInsets.all(8),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                                  color: Colors.white, // Light greyish background for card
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
                                    child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Profile & Name Row
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 28,
                                        backgroundImage: NetworkImage(item.userDetails?.profileImage ?? ''),
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                        item.userDetails?.name ?? 'Unknown User',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                                            ),
                                            SizedBox(height: 2),
                                            buildUserInfo(item).isNotEmpty
                          ? Text(
                              buildUserInfo(item),
                              style: TextStyle(color: Colors.black54, fontSize: 14),
                              overflow: TextOverflow.ellipsis,
                            )
                          : SizedBox.shrink(),
                                            SizedBox(height: 2),
                                            Row(
                                              children: [
                                                Icon(Icons.access_time, size: 16, color: Colors.grey),
                                                SizedBox(width: 4),
                                                Text(
                                                                        item.createdAt ?? '',
                                                                        style: TextStyle(fontSize: 12, color: Colors.grey),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                        GestureDetector(
                                          onTap: () {
                        final controller = Get.find<SinglepostController>();
                                   controller.fetchPostDetails(item.idHash);
                                  Get.to(() => MarketplaceDetailPage());
                                          },
                                          child: Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: Colors.grey,
                        ),
                                        ),
                                    ],
                                  ),
                                  SizedBox(height: 12),
                                  // Request Chip
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.campaign, color: Color(0xFFFF3D36), size: 18),
                                        SizedBox(width: 6),
                                        Expanded(
                                          child: Wrap(
                                            children: [
                                              Text(
                                                item.description ?? '',
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Divider(),
                                  SizedBox(height: 4),
                                  // Budget
                                  Text(
                                    "Budget: ₹${item.requestDetails?.budget ?? 'N/A'}",
                                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 15),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    "Brand: ${item.requestDetails?.brand ?? 'N/A'}",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  SizedBox(height: 2),
                                  // Type
                                  Text(
                                    "Type: ${item.serviceType ?? 'N/A'}",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  SizedBox(height: 2),
                                  // Language
                                  Text(
                                    "Language: ${item.requestDetails?.languages.join(', ') ?? 'N/A'}",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  SizedBox(height: 4),
                                  // Description slug
                                  Text(
                                    "${item.slug ?? ''}",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  SizedBox(height: 10),
                                 
                                  // Footer Chips Row
                                  Row(
  children: [
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F3F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const FaIcon(FontAwesomeIcons.instagram, size: 16, color: Colors.black),
          const SizedBox(width: 6),
          Text(
            '${item.requestDetails?.followersRange.igFollowersMin ?? 'N/A'} - ${item.requestDetails?.followersRange.igFollowersMax ?? 'N/A'}',
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    ),
    const SizedBox(width: 6),
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F3F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.apps, size: 16, color: Colors.black),
          const SizedBox(width: 6),
          Text(
            item.requestDetails?.categories.join(', ') ?? 'N/A',
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    ),
  ],
),
                                ],
                                    ),
                                  ),
                                ),    // HIGH VALUE badge
                                    if (item.isHighValue)
                                Positioned(
                                  // top: 4,
                                  right: 10,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFFFA500), // Orange color
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          'HIGH VALUE',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                  ],
                                ),
                      );                 },
                  );
                }),
              ),
            ],
          ),
        ),
      );
    });
  }
}
