import 'package:flutter/material.dart';
//import 'package:ionicons/ionicons.dart'; // ใช้ไอคอนจาก Ionicons (เพิ่มใน pubspec.yaml)

class TripDetailPage extends StatelessWidget {
  const TripDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> trip = {
      "title": "ทริปเหนือ 2025",
      "date": "15 มกราคม 2568 - 20 มกราคม 2568",
      "cover":
          "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=60",
      "timeline": [
        {
          "day": 1,
          "date": "15 มกราคม 2568",
          "title": "วันแรก - ดอยสุเทพ",
          "detail":
              "เช้าวันแรก ขึ้นไปนมัสการพระธาตุดอยสุเทพ วิวสวยมาก อากาศเย็นสบาย",
          "location": "วัดพระธาตุดอยสุเทพ",
          "image":
              "https://images.unsplash.com/photo-1585123334904-6e3a1f3a38e9?auto=format&fit=crop&w=800&q=60",
          "tags": "🙏 ⛰️ 🙂",
        },
        {
          "day": 2,
          "date": "16 มกราคม 2568",
          "title": "วันสอง - ถนนนิมมาน",
          "detail": "แวะคาเฟ่ เดินเล่นย่านนิมมาน ถ่ายรูปบรรยากาศสุดชิล ☕📸",
          "location": "ย่านนิมมานเหมินทร์",
          "image":
              "https://images.unsplash.com/photo-1600891964599-f61ba0e24092?auto=format&fit=crop&w=800&q=60",
          "tags": "☕ 📸 🛍️",
        }
      ]
    };

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // Cover Section
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(trip['title'] as String),
              background: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                child: Image.network(
                  trip['cover'] as String,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // วันที่
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined,
                          color: Colors.grey, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        trip['date'] as String,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // ปุ่ม แผนที่ / สรุปทริป
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _menuButton(Icons.map_outlined, "แผนที่"),
                      _menuButton(Icons.bar_chart_outlined, "สรุปทริป"),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Timeline Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Timeline การเดินทาง",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600)),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add, size: 16),
                        label: const Text("เพิ่มบันทึก"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Timeline list
                  Column(
                    children: (trip['timeline'] as List)
                        .map<Widget>((item) =>
                            _buildTimelineItem(context, item as Map<String, dynamic>))
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ปุ่มเมนูด้านบน
  Widget _menuButton(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.black54, size: 18),
          const SizedBox(width: 6),
          Text(label,
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // การ์ด Timeline แต่ละวัน
  Widget _buildTimelineItem(BuildContext context, Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 28),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // หมายเลขวัน
          Column(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: const Color(0xFFE6F0FF),
                child: Text("${item['day']}",
                    style: const TextStyle(
                        color: Color(0xFF3366FF),
                        fontWeight: FontWeight.bold)),
              ),
              Container(
                width: 2,
                height: 100,
                color: const Color(0xFFCDE0FF),
              ),
            ],
          ),
          const SizedBox(width: 12),

          // Card เนื้อหา
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.network(
                      item['image'] as String,
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['date'] as String,
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 13)),
                        const SizedBox(height: 2),
                        Text(item['title'] as String,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 15)),
                        const SizedBox(height: 6),
                        Text(item['detail'] as String,
                            style: const TextStyle(
                                fontSize: 14, color: Colors.black87)),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined,
                                size: 14, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(item['location'] as String,
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 13)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(item['tags'] as String, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}