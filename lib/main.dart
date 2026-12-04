import 'package:flutter/material.dart';

void main() => runApp(const SmartDeskApp());

const Color bg = Color(0xFF080F24);
const Color panel = Color(0xFF172138);
const Color panel2 = Color(0xFF202B43);
const Color blue = Color(0xFF2448B8);
const Color brightBlue = Color(0xFF0875E8);
const Color pale = Color(0xFFD9E0FF);
const Color muted = Color(0xFF9AA8C7);
const Color red = Color(0xFFB50920);
const Color green = Color(0xFF35C98A);
const Color amber = Color(0xFFFFB43B);

class SmartDeskApp extends StatelessWidget {
  const SmartDeskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartDesk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        fontFamily: 'Roboto',
        colorScheme: const ColorScheme.dark(
          primary: blue,
          surface: panel,
          onSurface: Colors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: panel,
          hintStyle: const TextStyle(color: muted, fontSize: 13),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  void openRole(BuildContext context, String role) {
    Widget page;
    switch (role) {
      case 'Teknisi':
        page = const TechnicianDashboard();
        break;
      case 'Supervisor':
        page = const SupervisorDashboard();
        break;
      case 'Administrator':
        page = const SupervisorDashboard();
        break;
      default:
        page = const CustomerDashboard();
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final email = TextEditingController(text: 'alex.turner@enterprise.id');
    final password = TextEditingController(text: 'SuperSecret123');
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 25),
                color: blue,
                child: Column(
                  children: [
                    Container(
                      width: 56, height: 56,
                      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
                    ),
                    const SizedBox(height: 12),
                    const Text('SmartDesk', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
                    const Text('CRM TICKETING HELPDESK', style: TextStyle(letterSpacing: 1.4, fontSize: 11, color: pale)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 25, 20, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Selamat Datang!', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    const Text('Masuk untuk memantau dan melaporkan tiket bantuan Anda.', style: TextStyle(color: muted, height: 1.4)),
                    const SizedBox(height: 25),
                    const FieldLabel('Email Korporat', trailing: 'Wajib'),
                    TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(prefixIcon: Icon(Icons.mail_outline), hintText: 'alex.turner@enterprise.id')),
                    const SizedBox(height: 18),
                    const FieldLabel('Kata Sandi', trailing: 'Kerahasiaan Akun'),
                    TextField(controller: password, obscureText: true, decoration: const InputDecoration(prefixIcon: Icon(Icons.lock_outline), suffixIcon: Icon(Icons.visibility_outlined), hintText: 'Kata sandi')),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const Icon(Icons.check_box, color: blue, size: 20),
                        const SizedBox(width: 8),
                        const Text('Ingat Saya', style: TextStyle(color: muted)),
                        const Spacer(),
                        TextButton(onPressed: () {}, child: const Text('Lupa Password?', style: TextStyle(color: pale))),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(width: double.infinity, child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: blue, foregroundColor: pale, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13))),
                      onPressed: () => openRole(context, 'Pelanggan'),
                      child: const Text('Masuk ke Akun  →', style: TextStyle(fontWeight: FontWeight.bold)),
                    )),
                    const SizedBox(height: 23),
                    const Center(child: Text('ATAU MASUK SEBAGAI PERAN LAIN', style: TextStyle(color: muted, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: .6))),
                    const SizedBox(height: 18),
                    const Row(children: [Text('PILIH PRESET DEMO:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11)), Spacer(), Text('Konsep UI', style: TextStyle(color: muted, fontSize: 11))]),
                    const SizedBox(height: 10),
                    GridView.count(
                      crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 2.55, crossAxisSpacing: 10, mainAxisSpacing: 10,
                      children: [
                        RoleTile(icon: Icons.person_outline, title: 'Pelanggan', subtitle: 'Buka Tiket', onTap: () => openRole(context, 'Pelanggan')),
                        RoleTile(icon: Icons.support_agent, title: 'Teknisi', subtitle: 'Tangani Isu', onTap: () => openRole(context, 'Teknisi')),
                        RoleTile(icon: Icons.analytics_outlined, title: 'Supervisor', subtitle: 'Monitoring SLA', onTap: () => openRole(context, 'Supervisor')),
                        RoleTile(icon: Icons.admin_panel_settings_outlined, title: 'Administrator', subtitle: 'Sistem Penuh', onTap: () => openRole(context, 'Administrator')),
                      ],
                    ),
                    const SizedBox(height: 22),
                    CardBox(child: Row(children: [
                      const Icon(Icons.support_agent, color: pale, size: 27),
                      const SizedBox(width: 12),
                      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Butuh bantuan IT Support?', style: TextStyle(fontWeight: FontWeight.bold)), Text('Hubungi Helpdesk 24/7', style: TextStyle(color: muted, fontSize: 12))])),
                      TextButton(onPressed: () {}, child: const Text('Kontak')),
                    ])),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RoleTile extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  const RoleTile({super.key, required this.icon, required this.title, required this.subtitle, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: blue.withOpacity(.25), borderRadius: BorderRadius.circular(8)), child: Icon(icon, color: pale, size: 19)),
        const SizedBox(width: 8),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          Text(subtitle, style: const TextStyle(color: muted, fontSize: 10)),
        ])),
      ]),
    ),
  );
}

class FieldLabel extends StatelessWidget {
  final String title;
  final String? trailing;
  const FieldLabel(this.title, {super.key, this.trailing});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)), const Spacer(), if (trailing != null) Text(trailing!, style: const TextStyle(color: muted, fontSize: 10))]),
  );
}

class CardBox extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  const CardBox({super.key, required this.child, this.padding = const EdgeInsets.all(14)});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity, padding: padding,
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(14)),
    child: child,
  );
}

class AppHeader extends StatelessWidget {
  final String title;
  final bool back;
  const AppHeader({super.key, required this.title, this.back = false});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 8, 18, 15),
    child: Row(children: [
      if (back) IconButton(onPressed: () => Navigator.maybePop(context), icon: const Icon(Icons.arrow_back, size: 20)) else const SizedBox(width: 4),
      const Spacer(),
      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        const Text('SMARTDESK HELPDESK', style: TextStyle(color: pale, fontSize: 9, letterSpacing: 1)),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ]),
      const SizedBox(width: 13),
      const Icon(Icons.notifications_none, color: muted, size: 21),
      const SizedBox(width: 8),
      const CircleAvatar(radius: 14, backgroundColor: pale, child: Icon(Icons.person, color: blue, size: 17)),
    ]),
  );
}

class BottomNav extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onTap;
  const BottomNav({super.key, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    const icons = <IconData>[
      Icons.home_outlined,
      Icons.add_circle_outline,
      Icons.confirmation_number_outlined,
      Icons.person_outline,
    ];
    const labels = <String>['Beranda', 'Buat Tiket', 'Tiket Saya', 'Akun'];

    return Container(
      decoration: const BoxDecoration(
        color: bg,
        border: Border(top: BorderSide(color: panel2, width: .5)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: List.generate(icons.length, (i) => Expanded(
          child: InkWell(
            onTap: () => onTap(i),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icons[i], size: 20, color: selected == i ? pale : muted),
                const SizedBox(height: 3),
                Text(
                  labels[i],
                  style: TextStyle(fontSize: 9, color: selected == i ? pale : muted),
                ),
              ],
            ),
          ),
        )),
      ),
    );
  }
}

class CustomerDashboard extends StatefulWidget {
  const CustomerDashboard({super.key});
  @override
  State<CustomerDashboard> createState() => _CustomerDashboardState();
}

class _CustomerDashboardState extends State<CustomerDashboard> {
  int tab = 0;

  void logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
          (route) => false,
    );
  }

  void select(int i) {
    if (i == 1) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateTicketPage()));
    } else if (i == 2) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const TicketDetailPage()));
    } else if (i == 3) {
      logout(context);
    } else {
      setState(() => tab = i);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      const AppHeader(title: 'Beranda'),
      Expanded(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        CardBox(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
          Text('● PORTAL PELANGGAN', style: TextStyle(color: pale, fontSize: 10, fontWeight: FontWeight.bold)),
          SizedBox(height: 8), Text('Halo, Pelanggan!', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          Text('Pantau laporan dan keluhan Anda secara real-time.', style: TextStyle(color: muted, fontSize: 12)),
        ])),
        const SizedBox(height: 12),
        Row(children: const [
          Expanded(child: MetricCard(title: 'Aktif', value: '12', caption: 'Total Tiket', icon: Icons.confirmation_number_outlined)),
          SizedBox(width: 10),
          Expanded(child: MetricCard(title: 'Berjalan', value: '4', caption: 'Diproses', icon: Icons.access_time)),
        ]),
        const SizedBox(height: 9),
        CardBox(padding: const EdgeInsets.all(11), child: const Row(children: [Icon(Icons.check_circle_outline, color: pale, size: 17), SizedBox(width: 9), Expanded(child: Text('8 Tiket terselesaikan bulan ini', style: TextStyle(fontSize: 11))), Text('Terselesaikan', style: TextStyle(color: pale, fontSize: 10))])),
        const SizedBox(height: 12),
        SizedBox(width: double.infinity, child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: pale, foregroundColor: bg, shape: const StadiumBorder(), padding: const EdgeInsets.symmetric(vertical: 14)),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateTicketPage())),
          child: const Text('+ Buat Tiket Baru', style: TextStyle(fontWeight: FontWeight.bold)),
        )),
        const SizedBox(height: 22),
        const SectionTitle('Tiket Terbaru', trailing: 'Lihat Semua ›'),
        const SizedBox(height: 10),
        const Wrap(spacing: 6, children: [Pill('Semua', active: true), Pill('Urgent'), Pill('High'), Pill('Medium'), Pill('Low')]),
        const SizedBox(height: 10),
        TicketSummary(id: '#TKT-001 • 10 mnt lalu', title: 'Server tidak dapat diakses', status: 'Dalam penanganan teknisi', priority: 'URGENT', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TicketDetailPage()))),
        TicketSummary(id: '#TKT-002 • 1 jam lalu', title: 'Email bisnis tidak bisa kirim lampiran', status: 'Menunggu respon tim IT', priority: 'HIGH', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TicketDetailPage()))),
        TicketSummary(id: '#TKT-003 • Kemarin', title: 'Permintaan lisensi software baru', status: 'Selesai diverifikasi', priority: 'MEDIUM', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TicketDetailPage()))),
        const SizedBox(height: 10),
        CardBox(child: Row(children: const [Icon(Icons.support_agent, color: pale, size: 30), SizedBox(width: 10), Expanded(child: Text('Butuh bantuan darurat?\nHubungi Hotline Prioritas 24/7 kami sekarang.', style: TextStyle(fontSize: 11, color: pale, height: 1.4)))])),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: pale,
              side: const BorderSide(color: panel2),
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: const StadiumBorder(),
            ),
            onPressed: () => logout(context),
            icon: const Icon(Icons.logout, size: 17),
            label: const Text('Keluar Akun', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 10),
        const Center(child: Text('Angka dan tiket merupakan data contoh untuk simulasi CRM.', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 9))),
      ]))),
    ])),
    bottomNavigationBar: BottomNav(selected: tab, onTap: select),
  );
}

class MetricCard extends StatelessWidget {
  final String title, value, caption;
  final IconData icon;
  const MetricCard({super.key, required this.title, required this.value, required this.caption, required this.icon});
  @override
  Widget build(BuildContext context) => CardBox(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Row(children: [Icon(icon, color: pale, size: 17), const Spacer(), Text(title, style: const TextStyle(color: pale, fontSize: 10))]),
    const SizedBox(height: 10), Text(value, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
    Text(caption, style: const TextStyle(color: muted, fontSize: 11)),
  ]));
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? trailing;
  const SectionTitle(this.title, {super.key, this.trailing});
  @override
  Widget build(BuildContext context) => Row(children: [Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))), if (trailing != null) Text(trailing!, style: const TextStyle(color: pale, fontSize: 10))]);
}

class Pill extends StatelessWidget {
  final String text;
  final bool active;
  const Pill(this.text, {super.key, this.active = false});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
    decoration: BoxDecoration(color: active ? pale : panel2, borderRadius: BorderRadius.circular(30)),
    child: Text(text, style: TextStyle(color: active ? bg : muted, fontSize: 10, fontWeight: FontWeight.w600)),
  );
}

class TicketSummary extends StatelessWidget {
  final String id, title, status, priority;
  final VoidCallback onTap;
  const TicketSummary({super.key, required this.id, required this.title, required this.status, required this.priority, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 9), padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(13)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Text(id, style: const TextStyle(color: muted, fontSize: 10)), const Spacer(), PriorityTag(priority)]),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 7),
        Row(children: [const Icon(Icons.circle, color: blue, size: 7), const SizedBox(width: 6), Expanded(child: Text(status, style: const TextStyle(color: muted, fontSize: 10))), const Icon(Icons.chevron_right, color: muted, size: 17)]),
      ]),
    ),
  );
}

class PriorityTag extends StatelessWidget {
  final String value;
  const PriorityTag(this.value, {super.key});
  @override
  Widget build(BuildContext context) {
    final color = value == 'URGENT' ? red : value == 'HIGH' ? const Color(0xFF775B19) : panel2;
    return Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)), child: Text(value, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white)));
  }
}

class CreateTicketPage extends StatefulWidget {
  const CreateTicketPage({super.key});
  @override
  State<CreateTicketPage> createState() => _CreateTicketPageState();
}

class _CreateTicketPageState extends State<CreateTicketPage> {
  String category = 'Jaringan & Server';
  String priority = 'Urgent';
  bool notify = true;
  final subject = TextEditingController();
  final description = TextEditingController();
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      const AppHeader(title: 'Buat Tiket'),
      Expanded(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        CardBox(child: Row(children: const [Icon(Icons.support_agent, color: pale, size: 28), SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Formulir Laporan Kendala', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)), Text('Sampaikan detail masalah yang Anda hadapi untuk ditangani teknisi kami.', style: TextStyle(color: muted, fontSize: 11))]))])),
        const SizedBox(height: 18),
        const FieldLabel('Subjek Kendala / Judul Singkat *', trailing: '0/80'),
        TextField(controller: subject, maxLength: 80, decoration: const InputDecoration(counterText: '', hintText: 'Contoh: Tidak bisa login ke portal intranet', prefixIcon: Icon(Icons.short_text))),
        const SizedBox(height: 12),
        const FieldLabel('Kategori Masalah *'),
        DropdownButtonFormField<String>(value: category, dropdownColor: panel, decoration: const InputDecoration(prefixIcon: Icon(Icons.grid_view)), items: const ['Jaringan & Server', 'Software', 'Hardware', 'Akun'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => category = v ?? category)),
        const SizedBox(height: 15),
        const FieldLabel('Tingkat Prioritas *', trailing: 'Ditangani dalam < 30 menit'),
        Row(
          children: ['Low', 'Medium', 'High', 'Urgent'].map((p) => Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 5),
              child: InkWell(
                onTap: () => setState(() => priority = p),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  decoration: BoxDecoration(
                    color: priority == p ? (p == 'Urgent' ? red : blue) : panel,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(children: [
                    Icon(
                      Icons.circle,
                      size: 8,
                      color: p == 'Low'
                          ? green
                          : p == 'Medium'
                          ? amber
                          : p == 'High'
                          ? Colors.deepOrange
                          : Colors.redAccent,
                    ),
                    const SizedBox(height: 4),
                    Text(p, style: const TextStyle(fontSize: 10)),
                  ]),
                ),
              ),
            ),
          )).toList(),
        ),
        const SizedBox(height: 17),
        const FieldLabel('Deskripsi Masalah Lengkap *'),
        TextField(controller: description, maxLines: 4, decoration: const InputDecoration(hintText: 'Jelaskan kronologi kendala, pesan error yang muncul, dan langkah yang sudah dicoba...', alignLabelWithHint: true)),
        const SizedBox(height: 17),
        const FieldLabel('Lampiran Screenshot / Berkas'),
        CardBox(child: Column(children: const [
          Icon(Icons.cloud_upload_outlined, color: pale, size: 32),
          SizedBox(height: 8), Text('Upload Screenshot Error', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('Format PNG, JPG maks 5MB', style: TextStyle(color: muted, fontSize: 10)),
          SizedBox(height: 9), Pill('+ Tambah File'),
          SizedBox(height: 10),
          Row(children: [Icon(Icons.image_outlined, color: pale), SizedBox(width: 8), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('error_log_intranet.png', style: TextStyle(fontSize: 11)), Text('1.4 MB • Siap diunggah', style: TextStyle(color: muted, fontSize: 9))])), Icon(Icons.close, color: muted, size: 18)]),
        ])),
        const SizedBox(height: 12),
        CardBox(
          child: Row(children: [
            const Icon(Icons.notifications_active_outlined, color: blue),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Notifikasi Status Otomatis', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                Text('Kirim update via Email & WhatsApp', style: TextStyle(color: muted, fontSize: 10)),
              ]),
            ),
            Switch(
              value: notify,
              activeColor: brightBlue,
              onChanged: (v) => setState(() => notify = v),
            ),
          ]),
        ),
        const SizedBox(height: 14),
        SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: brightBlue, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 15), shape: const StadiumBorder()), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tiket contoh berhasil dikirim.'))), child: const Text('➤  Kirim Tiket Sekarang', style: TextStyle(fontWeight: FontWeight.bold)))),
        const SizedBox(height: 8),
        SizedBox(width: double.infinity, child: OutlinedButton(style: OutlinedButton.styleFrom(foregroundColor: pale, side: const BorderSide(color: panel2), padding: const EdgeInsets.symmetric(vertical: 14), shape: const StadiumBorder()), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tiket disimpan sebagai draft.'))), child: const Text('▱  Simpan sebagai Draft'))),
      ]))),
    ])),
    bottomNavigationBar: const BottomNav(selected: 1, onTap: _noopNav),
  );
}

void _noopNav(int i) {}

class TicketDetailPage extends StatelessWidget {
  const TicketDetailPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      const AppHeader(title: 'Detail Tiket', back: true),
      Expanded(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        CardBox(child: Row(children: [const Icon(Icons.sync, color: pale), const SizedBox(width: 10), const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('SLA Penanganan Aktif', style: TextStyle(fontWeight: FontWeight.bold)), Text('Sisa estimasi respon: ~18 menit', style: TextStyle(color: muted, fontSize: 10))])), const Pill('L2 ESCALATED')])),
        const SizedBox(height: 12),
        CardBox(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: const [Text('#TKT-001', style: TextStyle(fontWeight: FontWeight.bold)), SizedBox(width: 8), PriorityTag('URGENT'), Spacer(), Pill('Dalam Penanganan')]),
          const SizedBox(height: 10),
          const Text('Server tidak dapat diakses', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          const Text('Layanan endpoint core database merespons timeout 504 pada gateway utama.', style: TextStyle(color: muted, fontSize: 11)),
          const SizedBox(height: 14),
          Row(children: const [Expanded(child: MiniInfo('KATEGORI', 'Jaringan & Server')), SizedBox(width: 8), Expanded(child: MiniInfo('WAKTU LAPOR', '28 Okt, 09:15 WIB'))]),
          const SizedBox(height: 9),
          const MiniInfo('PELAPOR MASALAH', 'Ahmad Fauzi (Pelanggan) • Client VIP'),
          const SizedBox(height: 8),
          const MiniInfo('TEKNISI BERTUGAS', 'BS  •  Budi Santoso  •  L2 Network'),
        ])),
        const SizedBox(height: 15),
        const SectionTitle('Progres Penanganan', trailing: 'Step 3 dari 5'),
        const SizedBox(height: 10),
        const ProgressStep(number: '1', title: 'Tiket Dibuat', detail: 'Tiket berhasil dicatat oleh sistem dari portal klien.', time: '09:15', done: true),
        const ProgressStep(number: '2', title: 'Verifikasi & AI Naive Bayes', detail: 'Klasifikasi otomatis model akurasi 98.4%: Critical Network Outage.', time: '09:20', done: true),
        const ProgressStep(number: '3', title: 'Penanganan Teknisi', detail: 'Teknisi L2 Budi Santoso sedang isolasi node server & reset balancer.', time: 'Aktif Sekarang', active: true),
        const ProgressStep(number: '4', title: 'Penyelesaian & Solusi', detail: 'Verifikasi ping, latensi, dan laporan tindakan final.', time: 'Menunggu'),
        const ProgressStep(number: '5', title: 'Konfirmasi & Survei', detail: 'Penutupan resmi tiket oleh pengguna beserta penilaian CSAT.', time: 'Tahap Akhir'),
        const SizedBox(height: 10),
        CardBox(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: const [Icon(Icons.chat_bubble_outline, color: pale), SizedBox(width: 8), Text('Komunikasi & Log', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)), Spacer(), Icon(Icons.circle, color: green, size: 8), Text(' Live Sync', style: TextStyle(color: muted, fontSize: 9))]),
          const SizedBox(height: 12),
          const ChatBubble(name: 'Ahmad Fauzi', role: 'Pelanggan', time: '09:15 WIB', message: 'Halo tim IT, web aplikasi kami kembali memunculkan pesan "Gateway Timeout 504". Tolong dicek secepatnya ya, operasional kasir terdampak.'),
          const ChatBubble(name: 'Budi Santoso', role: 'Teknisi', time: '09:30 WIB', message: 'Halo Ahmad, kami sedang merestart modul load balancer di data center. Estimasi pemulihan 20 menit.', mine: true),
          const SizedBox(height: 8),
          const TextField(decoration: InputDecoration(hintText: 'Tulis balasan atau info tambahan...', suffixIcon: Icon(Icons.send, color: pale))),
        ])),
        const SizedBox(height: 12),
        SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () {}, child: const Text('⚠  Eskalasi Masalah ke Manager'))),
        SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: panel2, foregroundColor: green), onPressed: () {}, child: const Text('✓  Tutup Tiket Jika Selesai'))),
      ]))),
    ])),
  );
}

class MiniInfo extends StatelessWidget {
  final String label, value;
  const MiniInfo(this.label, this.value, {super.key});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: bg.withOpacity(.55), borderRadius: BorderRadius.circular(9)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: const TextStyle(color: muted, fontSize: 8, fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text(value, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600))]));
}

class ProgressStep extends StatelessWidget {
  final String number, title, detail, time;
  final bool done, active;
  const ProgressStep({super.key, required this.number, required this.title, required this.detail, required this.time, this.done = false, this.active = false});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 13), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
    CircleAvatar(radius: 11, backgroundColor: done ? green.withOpacity(.2) : active ? blue : panel2, child: Text(number, style: const TextStyle(fontSize: 10, color: pale))),
    const SizedBox(width: 10),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Expanded(child: Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: active ? pale : Colors.white))), Text(time, style: const TextStyle(color: muted, fontSize: 9))]), const SizedBox(height: 3), Text(detail, style: const TextStyle(color: muted, fontSize: 10, height: 1.35))])),
  ]));
}

class ChatBubble extends StatelessWidget {
  final String name, role, time, message;
  final bool mine;
  const ChatBubble({super.key, required this.name, required this.role, required this.time, required this.message, this.mine = false});
  @override
  Widget build(BuildContext context) => Align(alignment: mine ? Alignment.centerRight : Alignment.centerLeft, child: Container(
    width: MediaQuery.of(context).size.width * .78, margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(11),
    decoration: BoxDecoration(color: mine ? blue.withOpacity(.5) : panel2, borderRadius: BorderRadius.circular(12)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Expanded(child: Text('$name  •  $role', style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: pale))), Text(time, style: const TextStyle(fontSize: 8, color: muted))]),
      const SizedBox(height: 6), Text(message, style: const TextStyle(fontSize: 10, height: 1.4)),
    ]),
  ));
}

class TechnicianDashboard extends StatelessWidget {
  const TechnicianDashboard({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      const AppHeader(title: 'Beranda'),
      Expanded(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        CardBox(child: Row(children: const [CircleAvatar(backgroundColor: blue, child: Icon(Icons.person, color: pale)), SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Halo, Budi Santoso', style: TextStyle(fontWeight: FontWeight.bold)), Text('Teknisi Spesialis Jaringan (L2)', style: TextStyle(color: muted, fontSize: 10))])), Pill('● On-Duty')])),
        const SizedBox(height: 12),
        Row(children: const [Expanded(child: MetricCard(title: 'SEDANG AKTIF', value: '5', caption: 'Tiket Ditugaskan', icon: Icons.assignment_outlined)), SizedBox(width: 9), Expanded(child: MetricCard(title: 'KONFIRMASI', value: '3', caption: 'Menunggu Solusi', icon: Icons.hourglass_empty))]),
        const SizedBox(height: 9),
        Row(children: const [Expanded(child: MetricCard(title: 'MINGGU INI', value: '14', caption: 'Tiket Diselesaikan', icon: Icons.task_alt)), SizedBox(width: 9), Expanded(child: MetricCard(title: 'KINERJA SLA', value: '98%', caption: 'Tepat Waktu', icon: Icons.bolt))]),
        const SizedBox(height: 10),
        CardBox(child: const Row(children: [Icon(Icons.qr_code_scanner, color: pale), SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Scan QR Perangkat', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)), Text('Verifikasi nomor seri aset', style: TextStyle(color: muted, fontSize: 10))])), Icon(Icons.chevron_right, color: muted)])),
        const SizedBox(height: 8),
        SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: pale, foregroundColor: bg), onPressed: () {}, child: const Text('▣  Ambil Tiket Baru'))),
        const SizedBox(height: 18),
        const SectionTitle('Daftar Pekerjaan Lapangan', trailing: 'Auto-sync'),
        const SizedBox(height: 10),
        const Wrap(spacing: 6, children: [Pill('Ditugaskan ke Saya', active: true), Pill('Antrean Pool'), Pill('Prioritas')]),
        const SizedBox(height: 10),
        JobCard(id: '#TKT-001', priority: 'URGENT', title: 'Server database SAP internal tidak dapat diakses', detail: 'Akses ERP terhenti mendadak di seluruh klaster data center. Tim operasional gudang tertunda proses dispatching.', person: 'Ahmad Fauzi', asset: 'DC Rack 04', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TechnicianTaskPage()))),
        JobCard(id: '#TKT-004', priority: 'HIGH', title: 'Koneksi VPN Kantor Cabang Surabaya Putus', detail: 'IPSec Gateway tunnel drop berulang kali setelah update firmware router edge pagi hari.', person: 'Siti Rahma', asset: 'Cisco RV340', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TechnicianTaskPage()))),
        JobCard(id: '#TKT-008', priority: 'MEDIUM', title: 'Printer Jaringan Divisi Finance Offline', detail: 'Perangkat printer multifungsi tidak menerima spooling cetak invoice akhir bulan dari subnet accounting.', person: 'Lantai 3, Ruang Keuangan', asset: 'HP LaserJet P4015', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TechnicianTaskPage()))),
        const SizedBox(height: 10),
        const SectionTitle('Alat Bantu & Eskalasi Teknisi'),
        const SizedBox(height: 8),
        const CardBox(child: Column(children: [HelperRow(Icons.menu_book, 'Knowledge Base & Runbook Solusi', 'Dokumentasi penanganan cepat insiden jaringan & sistem'), Divider(color: panel2), HelperRow(Icons.history, 'Log Riwayat Perbaikan', 'Catatan teknis perbaikan perangkat & pergantian sparepart'), Divider(color: panel2), HelperRow(Icons.support_agent, 'Kontak Eskalasi L3 / Supervisor', 'Hotline siaga Arsitek Jaringan & Tim Keamanan IT')])),
        const SizedBox(height: 12),
        const Center(child: Text('SmartDesk Core Engine v4.8 • NOC Gateway Aktif\nShift Teknisi: 08.00 - 17.00 WIB • SLA Realtime Guard', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 9))),
      ]))),
    ])),
    bottomNavigationBar: BottomNav(selected: 0, onTap: (i) { if (i == 1) Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateTicketPage())); if (i == 2) Navigator.push(context, MaterialPageRoute(builder: (_) => const TechnicianTaskPage())); }),
  );
}

class JobCard extends StatelessWidget {
  final String id, priority, title, detail, person, asset;
  final VoidCallback onTap;
  const JobCard({super.key, required this.id, required this.priority, required this.title, required this.detail, required this.person, required this.asset, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(onTap: onTap, child: Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(13)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Row(children: [Text(id, style: const TextStyle(color: muted, fontSize: 10)), const SizedBox(width: 8), PriorityTag(priority), const Spacer(), const Text('Sisa 18 Menit', style: TextStyle(color: amber, fontSize: 9))]),
    const SizedBox(height: 8), Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
    const SizedBox(height: 5), Text(detail, style: const TextStyle(color: muted, fontSize: 10, height: 1.35)),
    const SizedBox(height: 10), Row(children: [const Icon(Icons.person, size: 15, color: muted), const SizedBox(width: 5), Expanded(child: Text(person, style: const TextStyle(fontSize: 10))), const Icon(Icons.computer, size: 14, color: muted), const SizedBox(width: 4), Text(asset, style: const TextStyle(fontSize: 9, color: muted))]),
    const SizedBox(height: 10), SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: pale, foregroundColor: bg), onPressed: onTap, child: const Text('▶  Lanjutkan Pengerjaan'))),
  ])));
}

class HelperRow extends StatelessWidget {
  final IconData icon;
  final String title, detail;
  const HelperRow(this.icon, this.title, this.detail, {super.key});
  @override
  Widget build(BuildContext context) => Row(children: [Icon(icon, color: pale, size: 19), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)), Text(detail, style: const TextStyle(color: muted, fontSize: 9))])), const Icon(Icons.chevron_right, color: muted, size: 17)]);
}

class TechnicianTaskPage extends StatefulWidget {
  const TechnicianTaskPage({super.key});
  @override
  State<TechnicianTaskPage> createState() => _TechnicianTaskPageState();
}

class _TechnicianTaskPageState extends State<TechnicianTaskPage> {
  int stage = 1;
  final checks = [true, true, false, false];
  final note = TextEditingController();
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      const AppHeader(title: 'Detail Tiket', back: true),
      Expanded(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        CardBox(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: const [Text('#TKT-001', style: TextStyle(fontWeight: FontWeight.bold)), SizedBox(width: 8), PriorityTag('URGENT'), Spacer(), Pill('18:23 SLA')]),
          const SizedBox(height: 8), const Text('Server database SAP internal tidak dapat diakses', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8), const Text('Batas Waktu Resolusi (SLA L2: 60 Menit) • Tersisa 18 Menit', style: TextStyle(color: amber, fontSize: 9)),
          const SizedBox(height: 10), const MiniInfo('PELAPOR • LOKASI', 'Ahmad Fauzi VIP  •  DC Rack 04 (Lt. 2)'),
          const SizedBox(height: 8), const MiniInfo('TEKNISI BERTUGAS', 'BS  •  Budi Santoso  •  L2 Lead • Jaringan & Server Enterprise'),
        ])),
        const SizedBox(height: 14),
        const SectionTitle('Pembaruan Tahap Pengerjaan', trailing: 'Wajib'),
        const SizedBox(height: 8),
        CardBox(child: Column(children: List.generate(5, (i) => RadioListTile<int>(
          dense: true, contentPadding: EdgeInsets.zero, value: i, groupValue: stage, activeColor: pale, onChanged: (v) => setState(() => stage = v ?? stage),
          title: Text(['Investigasi & Analisis Masalah', 'Tindakan Perbaikan (Sedang Berjalan)', 'Uji Coba & Konfirmasi User', 'Selesai / Resolusi Berhasil', 'Perlu Eskalasi ke L3 / Supervisor'][i], style: const TextStyle(fontSize: 11)),
        )))),
        const SizedBox(height: 14),
        const SectionTitle('Daftar Verifikasi Pekerjaan', trailing: '2/4 Selesai'),
        const SizedBox(height: 7),
        CardBox(child: Column(children: List.generate(4, (i) => CheckboxListTile(
          dense: true, contentPadding: EdgeInsets.zero, controlAffinity: ListTileControlAffinity.leading, activeColor: blue,
          value: checks[i], onChanged: (v) => setState(() => checks[i] = v ?? false),
          title: Text(['Isolasi node server & failover instance', 'Verifikasi koneksi port database (3306/5432)', 'Jalankan tes latensi & query beban puncak', 'Konfirmasi akses normal dari sisi klien'][i], style: const TextStyle(fontSize: 10)),
        )))),
        const SizedBox(height: 14),
        const FieldLabel('Catatan Tindakan Teknis', trailing: 'Log Resmi'),
        TextField(controller: note, maxLines: 3, decoration: const InputDecoration(hintText: 'Tuliskan tindakan teknis yang dilakukan, part yang diganti, atau konfigurasi yang diubah...')),
        const SizedBox(height: 14),
        const SectionTitle('Lampiran Bukti Pekerjaan', trailing: 'Maks 3 File'),
        const SizedBox(height: 8),
        CardBox(child: Row(children: const [Expanded(child: MiniInfo('FILE BUKTI', 'log_failover.png')), SizedBox(width: 8), Expanded(child: MiniInfo('FILE BUKTI', 'rack04_diag.jpg')), SizedBox(width: 8), Expanded(child: Icon(Icons.add_a_photo_outlined, color: pale, size: 28))])),
        const SizedBox(height: 14),
        const SectionTitle('Komponen / Suku Cadang (Opsional)', trailing: 'Inventory'),
        const SizedBox(height: 8),
        const CardBox(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Catat jika dilakukan penggantian fisik modul atau kabel.', style: TextStyle(color: muted, fontSize: 10)), SizedBox(height: 8), Pill('SFP+ Module 10Gbps'), SizedBox(height: 6), Pill('Patchcord LC-LC 3m'), SizedBox(height: 8), TextField(decoration: InputDecoration(hintText: 'Tambah nama part atau serial number...'))])),
        const SizedBox(height: 14),
        const SectionTitle('Log Riwayat Penanganan'),
        const SizedBox(height: 8),
        const CardBox(child: Column(children: [HelperRow(Icons.circle, 'Teknisi Memulai Pengerjaan', 'Budi Santoso tiba di lokasi DC Rack 04 dan menghubungkan console serial.'), Divider(color: panel2), HelperRow(Icons.circle, 'Klasifikasi Naive Bayes Otomatis', 'Kategori diatur ke Jaringan & Server dengan confidence 96.4%.'), Divider(color: panel2), HelperRow(Icons.circle, 'Tiket Dibuat oleh Sistem', 'Pelapor: Ahmad Fauzi melalui WhatsApp Gateway Helpdesk.')])),
        const SizedBox(height: 12),
        SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: pale, foregroundColor: bg), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Status pekerjaan diperbarui.'))), child: const Text('✓  Simpan & Perbarui Status'))),
        Row(children: [Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Eskalasi ke L3 / Lead', style: TextStyle(fontSize: 10)))), const SizedBox(width: 8), Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Pesan ke Pelapor', style: TextStyle(fontSize: 10))))]),
      ]))),
    ])),
  );
}

class SupervisorDashboard extends StatelessWidget {
  const SupervisorDashboard({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      const AppHeader(title: 'Beranda'),
      Expanded(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('COMMAND CENTER', style: TextStyle(color: pale, fontSize: 9, letterSpacing: 1)),
        const Text('Halo, Hendra Pratama', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const Text('IT Supervisor • Service Delivery Lead', style: TextStyle(color: muted, fontSize: 10)),
        const Text('Monitoring Operasional & Analitik SLA Helpdesk', style: TextStyle(color: muted, fontSize: 10)),
        const SizedBox(height: 12),
        CardBox(child: Row(children: const [Icon(Icons.verified_user_outlined, color: green), SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Semua SLA dalam Batas Aman', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11)), Text('Operasional normal. 1 peringatan risiko membutuhkan atensi cepat Anda.', style: TextStyle(color: muted, fontSize: 9))])), Pill('Score 94.2%')])),
        const SizedBox(height: 10),
        Row(children: const [Expanded(child: MetricCard(title: 'Tiket Aktif', value: '28', caption: 'Tiket berjalan • ↑ 12% dr kemarin', icon: Icons.confirmation_number_outlined)), SizedBox(width: 8), Expanded(child: MetricCard(title: 'Risiko SLA', value: '1', caption: 'Butuh eskalasi segera', icon: Icons.warning_amber_outlined))]),
        const SizedBox(height: 8),
        Row(children: const [Expanded(child: MetricCard(title: 'Resp. Time', value: '4.8m', caption: 'Target < 15 Menit', icon: Icons.bolt)), SizedBox(width: 8), Expanded(child: MetricCard(title: 'CSAT Score', value: '4.9', caption: '98% Puas • /5.0', icon: Icons.star_outline))]),
        const SizedBox(height: 15),
        const SectionTitle('Tindakan Cepat Supervisor', trailing: '3 Perintah Aktif'),
        const SizedBox(height: 8),
        Row(children: [Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: panel2, foregroundColor: pale), onPressed: () {}, child: const Text('Koreksi AI Naive Bayes', style: TextStyle(fontSize: 10)))), const SizedBox(width: 7), Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: blue, foregroundColor: pale), onPressed: () {}, child: const Text('Eskalasi Mandek', style: TextStyle(fontSize: 10))))]),
        const SizedBox(height: 15),
        const SectionTitle('Tiket Butuh Keputusan', trailing: 'Prioritas Utama'),
        const SizedBox(height: 8),
        CardBox(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: const [Text('#TKT-001', style: TextStyle(fontSize: 10)), SizedBox(width: 7), PriorityTag('URGENT'), Spacer(), Text('14 Menit lalu', style: TextStyle(color: muted, fontSize: 9))]),
          const SizedBox(height: 7), const Text('Server Database Core Tidak Dapat Diakses', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const Text('Status: Dalam Penanganan (L2 Budi Santoso)', style: TextStyle(color: muted, fontSize: 9)),
          const SizedBox(height: 8), const MiniInfo('CATATAN TEKNISI', 'Memerlukan hak akses root L3 Infrastructure untuk failover instance replica.'),
          const SizedBox(height: 8), Row(children: [Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: pale, foregroundColor: bg), onPressed: () {}, child: const Text('Setujui Eskalasi', style: TextStyle(fontSize: 10)))), const SizedBox(width: 7), Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Beri Instruksi', style: TextStyle(fontSize: 10))))]),
        ])),
        const SizedBox(height: 9),
        CardBox(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
          Row(children: [Text('#TKT-005', style: TextStyle(fontSize: 10)), SizedBox(width: 7), PriorityTag('HIGH'), Spacer(), Text('Breach dlm 8 Mnt', style: TextStyle(color: red, fontSize: 9))]),
          SizedBox(height: 7), Text('Integrasi API Payment Gateway Gagal Otentikasi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          Text('Teknisi: Rian (L1) • Beban: 100%', style: TextStyle(color: muted, fontSize: 10)),
          SizedBox(height: 8), Pill('Reassign / Tambah Teknisi (Maya Sari)'),
        ])),
        const SizedBox(height: 15),
        const SectionTitle('Beban Kerja Tim (On Duty)', trailing: 'Kelola Tim'),
        const SizedBox(height: 8),
        const CardBox(child: Column(children: [TeamLoad(name: 'Budi Santoso', detail: 'L2 Network • On Duty', tickets: '3 Tiket', percent: .80), SizedBox(height: 12), TeamLoad(name: 'Dwi Cahyo', detail: 'L1 Support • Overloaded', tickets: '5 Tiket', percent: .95), SizedBox(height: 12), TeamLoad(name: 'Maya Sari', detail: 'L2 System • Tersedia', tickets: '1 Tiket', percent: .30)])),
        const SizedBox(height: 15),
        const SectionTitle('Kategori Terbanyak Hari Ini', trailing: 'Total: 48 Laporan'),
        const SizedBox(height: 8),
        const CardBox(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Expanded(child: Text('Jaringan 42%', style: TextStyle(fontSize: 10))), Expanded(child: Text('Software 31%', style: TextStyle(fontSize: 10)))]),
          SizedBox(height: 7), LinearProgressIndicator(value: .42, minHeight: 8, backgroundColor: panel2, color: blue),
          SizedBox(height: 8), Row(children: [Expanded(child: Text('Hardware 18%', style: TextStyle(fontSize: 10))), Expanded(child: Text('Akun 9%', style: TextStyle(fontSize: 10)))]),
          SizedBox(height: 8), Text('Lonjakan insiden Jaringan terkonsentrasi di Lantai 4 Kantor Pusat.', style: TextStyle(color: muted, fontSize: 9)),
        ])),
      ]))),
    ])),
    bottomNavigationBar: BottomNav(selected: 0, onTap: (i) { if (i == 1) Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateTicketPage())); if (i == 2) Navigator.push(context, MaterialPageRoute(builder: (_) => const TicketDetailPage())); }),
  );
}

class TeamLoad extends StatelessWidget {
  final String name, detail, tickets;
  final double percent;
  const TeamLoad({super.key, required this.name, required this.detail, required this.tickets, required this.percent});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Row(children: [const CircleAvatar(radius: 14, backgroundColor: blue, child: Icon(Icons.person, size: 15)), const SizedBox(width: 8), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)), Text(detail, style: const TextStyle(color: muted, fontSize: 9))])), Text(tickets, style: const TextStyle(fontSize: 10))]),
    const SizedBox(height: 6), ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: percent, minHeight: 6, backgroundColor: panel2, color: percent > .9 ? red : blue)),
  ]);
}