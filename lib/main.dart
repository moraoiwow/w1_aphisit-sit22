import 'package:flutter/material.dart'; // นำเข้าแพ็กเกจหลักของ Flutter เพื่อใช้สร้าง UI แบบ Material Design

// ฟังก์ชัน main เป็นจุดเริ่มต้น (Entry Point) ของแอปพลิเคชัน
void main() {
  runApp(const MyApp()); // คำสั่งรันคลาส MyApp ให้เริ่มทำงานเป็นแอปฯ
}

// คลาส MyApp เป็น Stateless Widget สำหรับตั้งค่าเบื้องต้นของแอปฯ
class MyApp extends StatelessWidget {
  const MyApp({super.key}); // คอนสตรัคเตอร์ของคลาส MyApp

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // เป็น Widget หลักที่คุมภาพรวมของแอปฯ ทั้งหมด
      title: 'Flutter Demo', // กำหนดชื่อของแอปพลิเคชัน
      theme: ThemeData(
        // กำหนดรูปแบบ (Theme) ของแอปฯ
        colorScheme: ColorScheme.fromSeed(
          // สร้างชุดสีจากสีหลักที่กำหนด
          seedColor: Colors.deepPurple, // ใช้สีม่วงเข้มเป็นสีตั้งต้น
        ),
      ),
      initialRoute:
          '/', // กำหนดชื่อเส้นทาง (Route) แรกที่จะให้แสดงเมื่อเปิดแอปฯ
      routes: {
        // การกำหนดแผนที่เส้นทาง (Route Map) สำหรับการเปลี่ยนหน้า
        '/': (context) =>
            const MyHomePage(), // ถ้าเรียก '/' ให้ไปที่หน้า MyHomePage
        '/second': (context) =>
            const SecondPage(), // ถ้าเรียก '/second' ให้ไปที่หน้า SecondPage
      },
    );
  }
}

// ============================================
// หน้าจอหลัก: ข้อมูลส่วนตัว (MyHomePage)
// ============================================
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  // ฟังก์ชันช่วย (Helper Method) สำหรับสร้างแถวข้อมูล เพื่อไม่ต้องเขียนโค้ดซ้ำ
  Widget _buildInfoRow(
    IconData icon, // รับข้อมูลไอคอนที่จะใช้
    Color bgColor, // รับสีพื้นหลังของไอคอน
    String label, // รับข้อความหัวข้อ
    String value, // รับข้อมูลที่จะแสดง
  ) {
    return Container(
      // กล่องสำหรับจัดกลุ่มข้อมูลแต่ละแถว
      padding: EdgeInsets.all(14), // ระยะห่างภายในกล่อง 14 พิกเซล
      decoration: BoxDecoration(
        // การตกแต่งกล่อง
        color: Colors.grey[50], // พื้นหลังสีเทาจางๆ
        borderRadius: BorderRadius.circular(12), // ทำขอบโค้ง 12 พิกเซล
      ),
      child: Row(
        // จัดเรียงข้อมูลในแนวราบ (Icon + Text)
        children: [
          Container(
            // กล่องสำหรับใส่ไอคอน
            padding: EdgeInsets.all(10), // ระยะห่างรอบไอคอน
            decoration: BoxDecoration(
              color: bgColor, // ใช้สีที่ส่งมาจากพารามิเตอร์
              borderRadius: BorderRadius.circular(10), // ขอบโค้ง 10 พิกเซล
            ),
            child: Icon(
              icon,
              size: 28,
              color: Colors.grey[700],
            ), // แสดงไอคอนขนาด 28
          ),
          SizedBox(width: 15), // เว้นระยะห่างแนวนอน 15 พิกเซล
          Expanded(
            // ใช้พื้นที่ที่เหลือทั้งหมดใน Row สำหรับ Column ข้อความ
            child: Column(
              // จัดเรียงข้อความ 2 บรรทัดในแนวตั้ง
              crossAxisAlignment:
                  CrossAxisAlignment.start, // จัดข้อความให้ชิดซ้าย
              children: [
                Text(
                  label, // แสดงหัวข้อ (เช่น เบอร์โทรศัพท์)
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ), // กำหนดขนาดและสีตัวอักษร
                ),
                SizedBox(height: 4), // เว้นระยะห่างระหว่างบรรทัด 4 พิกเซล
                Text(
                  value, // แสดงข้อมูลจริง
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight:
                        FontWeight.w500, // กำหนดความหนาของตัวอักษรระดับปานกลาง
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // โครงสร้างพื้นฐานของหน้าจอ
      body: SafeArea(
        // ป้องกันเนื้อหาไปทับกับแถบแจ้งเตือนหรือรอยบากของโทรศัพท์
        child: Column(
          // จัดเรียง Header และเนื้อหาในแนวตั้ง
          children: [
            Container(
              // ส่วนหัวของหน้าจอ (Header)
              decoration: BoxDecoration(
                color: Colors.pink[100], // พื้นหลังสีเขียวหัวเป็ดอ่อน
              ),
              padding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 20,
              ), // ระยะห่างขอบแนวนอนและแนวตั้ง
              child: Center(
                // จัดเนื้อหาตรงกลาง
                child: Column(
                  children: [
                    Text(
                      "ข้อมูลส่วนตัว",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w500,
                        color: Colors.blueGrey[800],
                      ),
                    ),
                    SizedBox(height: 10), // เว้นระยะห่าง 10 พิกเซล
                    Container(
                      // ส่วนของรูปโปรไฟล์
                      padding: EdgeInsets.all(
                        6,
                      ), // ระยะห่างรอบรูป (เป็นเส้นขอบขาว)
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          80,
                        ), // ทำวงกลมล้อมรูป
                      ),
                      child: ClipOval(
                        // ตัดรูปให้เป็นวงกลมพอดี
                        child: Image.network(
                          // ดึงรูปภาพมาจากอินเทอร์เน็ต
                          "https://cdn.displate.com/artwork/857x1200/2024-04-22/d61a32eaf4eeaf3ab6c14f247323b460_28dc02a7a86b7fa5ba8879e3539a11c2.jpg",
                          width: 150, // ความกว้างรูป
                          height: 150, // ความสูงรูป
                          fit: BoxFit.cover, // ให้รูปขยายเต็มพื้นที่วงกลม
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text("Aphisit Hokkhountod"), // แสดงชื่อ
                    Text("aphisit.hokkhountod@e-tech.ac.th"), // แสดงอีเมล
                  ],
                ),
              ),
            ),

            Container(
              // ส่วนเนื้อหาด้านล่างที่มีรายการข้อมูล
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "ข้อมูลส่วนตัว",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 15),
                  // เรียกใช้ฟังก์ชัน _buildInfoRow เพื่อแสดงข้อมูลแต่ละรายการ
                  _buildInfoRow(
                    Icons.phone,
                    Colors.green[100]!,
                    "เบอร์โทรศัพท์",
                    "092-242-6887",
                  ),
                  SizedBox(height: 12),
                  _buildInfoRow(
                    Icons.cake,
                    Colors.pink[100]!,
                    "วันเกิด",
                    "13 กรกฎาคม 2547",
                  ),
                  SizedBox(height: 12),
                  _buildInfoRow(
                    Icons.location_on,
                    Colors.orange[100]!,
                    "ที่อยู่",
                    "ชลบุรี",
                  ),
                  SizedBox(height: 12),
                  _buildInfoRow(
                    Icons.school,
                    Colors.purple[100]!,
                    "การศึกษา",
                    "วิทยาลัยเทคโนโลยีภาคตะวันออก (อีเทค)",
                  ),
                  SizedBox(height: 20),

                  SizedBox(
                    // กล่องสำหรับกำหนดความกว้างของปุ่ม
                    width: double.infinity, // ทำให้ปุ่มกว้างเต็มหน้าจอ
                    child: ElevatedButton(
                      // ปุ่มแบบนูน
                      onPressed: () => Navigator.pushNamed(
                        context,
                        '/second',
                      ), // เมื่อกดจะทำการ Navigator ไปยังเส้นทางที่ชื่อว่า '/second'
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700], // สีพื้นหลังปุ่ม
                        padding: EdgeInsets.symmetric(
                          vertical: 15,
                        ), // ความสูงของปุ่ม
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            30,
                          ), // ทำปุ่มขอบมนวงรี
                        ),
                      ),
                      child: Text(
                        "Change Page",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// หน้าที่ 2: โปรไฟล์แบบ TikTok (SecondPage)
// ============================================
class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  // ฟังก์ชันช่วยสร้างข้อมูลตัวเลขสถิติด้านบน (เช่น ผู้ติดตาม)
  Widget _buildStatItem(String value, String label) {
    return Column(
      // จัดวางตัวเลขและคำบรรยายในแนวตั้ง
      mainAxisSize: MainAxisSize.min, // ใช้พื้นที่แนวตั้งเท่าที่จำเป็น
      children: [
        Text(
          value, // ตัวเลขสถิติ
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label, // ชื่อหัวข้อสถิติ
          style: TextStyle(fontSize: 13, color: Colors.grey[400]),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // กำหนดพื้นหลังของหน้าจอเป็นสีขาว
      appBar: AppBar(
        // แถบด้านบนของหน้า
        backgroundColor: Colors.white,
        elevation: 0, // ลบเงาใต้แถบ AppBar
        automaticallyImplyLeading: false, // ปิดการแสดงปุ่มย้อนกลับอัตโนมัติ
      ),
      body: SingleChildScrollView(
        // ทำให้หน้าจอสามารถเลื่อนขึ้นลงได้หากข้อมูลล้นจอ
        child: Column(
          // จัดวางเนื้อหาทั้งหมดเรียงต่อกันในแนวตั้ง
          children: [
            Padding(
              // ส่วนแสดงรูปโปรไฟล์และสถิติ
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                // จัดรูปโปรไฟล์และกลุ่มตัวเลขสถิติให้อยู่แนวเดียวกัน
                children: [
                  Container(
                    // ตกแต่งขอบรอบรูปโปรไฟล์
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey[300]!, width: 1),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        // ดึงรูปเดิมมาแสดงผล
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQm_jhbQQhD-4C5iRp2v_UPf-JIUrvAOS0MLw&s",
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Expanded(
                    // ให้ส่วนสถิติกินพื้นที่ที่เหลือในแนวราบ
                    child: IntrinsicHeight(
                      // ทำให้เส้นคั่นแนวตั้ง (VerticalDivider) สูงเท่ากับข้อความ
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment
                            .spaceEvenly, // กระจายพื้นที่ว่างเท่าๆ กัน
                        children: [
                          _buildStatItem("51", "กำลังติดตาม"),
                          VerticalDivider(
                            // เส้นแบ่งแนวตั้ง
                            color: Colors.grey[300],
                            thickness: 1,
                            indent: 0,
                            endIndent: 0,
                          ),
                          _buildStatItem("235 K", "ผู้ติดตาม"),
                          VerticalDivider(
                            color: Colors.grey[300],
                            thickness: 1,
                            indent: 0,
                            endIndent: 0,
                          ),
                          _buildStatItem("8 K", "ถูกใจและบันทึก"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            Padding(
              // ส่วนแสดงชื่อและไอคอน Verified
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Text(
                    "Aphisit Hokkhountod",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 5),
                  Icon(
                    Icons.verified,
                    color: Colors.blue[400],
                    size: 18,
                  ), // ไอคอนยืนยันตัวตนสีฟ้า
                ],
              ),
            ),

            const SizedBox(height: 5),

            Padding(
              // ส่วนแสดง TikTok ID
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Image.network(
                    // ไอคอนโลโก้ TikTok จิ๋ว
                    "https://cdn.pixabay.com/photo/2021/06/15/12/28/tiktok-6338432_1280.png",
                    width: 12,
                    height: 12,
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    "ืPog9gintem",
                    style: TextStyle(fontSize: 14),
                  ), // ชื่อไอดี
                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              // ส่วนของปุ่มติดตามและปุ่มแชร์
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    flex: 5, // สัดส่วนพื้นที่ปุ่มติดตาม (ให้ยาวกว่าปุ่มแชร์)
                    child: ElevatedButton(
                      onPressed: () {}, // ยังไม่ได้กำหนดฟังก์ชันเมื่อกด
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow[600], // ปุ่มสีเหลือง
                        foregroundColor: Colors.black, // ตัวอักษรสีดำ
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            4,
                          ), // ขอบมนเหลี่ยมเล็กน้อย
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        "ติดตาม",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    // กล่องตกแต่งสำหรับปุ่มแชร์
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.share,
                        color: Colors.black,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              // ส่วนแสดงรูปภาพผลงานด้านล่าง
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                // จัดเรียงรูปภาพ 2 รูปคู่กัน
                children: [
                  Expanded(
                    // รูปที่ 1 ขยายให้เต็มครึ่งซ้าย
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8), // ขอบมน 8 พิกเซล
                      child: Image.network(
                        "https://media.tenor.com/zxOs4Unxm_8AAAAe/dog-meme.png",
                        height: 250, // กำหนดความสูง
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 5), // ระยะห่างระหว่างรูป
                  Expanded(
                    // รูปที่ 2 ขยายให้เต็มครึ่งขวา
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        "https://i.pinimg.com/474x/c7/d5/1b/c7d51b69e121c9b9dc17628c1ab5651b.jpg",
                        height: 250,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50), // เว้นระยะห่างด้านล่างสุดของหน้า
          ],
        ),
      ),
    );
  }
}
