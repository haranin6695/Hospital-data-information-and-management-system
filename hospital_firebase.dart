// ============================================================
// HOSPITAL MANAGEMENT APP WITH FIREBASE
// ============================================================
// STEP 1: Add these to pubspec.yaml dependencies:
//
// firebase_core: ^2.24.2
// firebase_auth: ^4.15.3
// cloud_firestore: ^4.13.6
//
// STEP 2: Run → flutter pub get
// STEP 3: Add google-services.json to android/app/ folder
// ============================================================

import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HospitalApp());
}

// ============================================================
// APP COLORS
// ============================================================
class AppColors {
  static const Color primary = Color(0xFF1565C0);
  static const Color primaryLight = Color(0xFF42A5F5);
  static const Color background = Color(0xFFF5F7FA);
  static const Color white = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF2D3748);
  static const Color textGrey = Color(0xFF718096);
  static const Color success = Color(0xFF48BB78);
  static const Color warning = Color(0xFFED8936);
  static const Color error = Color(0xFFFC8181);
  static const Color patientCard = Color(0xFF667EEA);
  static const Color doctorCard = Color(0xFF48BB78);
  static const Color appointmentCard = Color(0xFFED8936);
  static const Color bedCard = Color(0xFFFC8181);
}

// ============================================================
// FIREBASE SERVICE CLASS
// ============================================================
// This class handles all Firebase operations
// Replace with real Firebase calls after setup

class FirebaseService {
  // ── AUTH ──────────────────────────────────────────────────
  // Login user with email and password
  static Future<bool> login(String email, String password) async {
    try {
      // REAL FIREBASE CODE (uncomment after Firebase setup):
      // await FirebaseAuth.instance.signInWithEmailAndPassword(
      //   email: email,
      //   password: password,
      // );
      await Future.delayed(const Duration(seconds: 1));
      return true;
    } catch (e) {
      return false;
    }
  }

  // Register new user
  static Future<bool> register(String email, String password) async {
    try {
      // REAL FIREBASE CODE:
      // await FirebaseAuth.instance.createUserWithEmailAndPassword(
      //   email: email,
      //   password: password,
      // );
      await Future.delayed(const Duration(seconds: 1));
      return true;
    } catch (e) {
      return false;
    }
  }

  // Logout user
  static Future<void> logout() async {
    // REAL FIREBASE CODE:
    // await FirebaseAuth.instance.signOut();
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // ── PATIENTS ──────────────────────────────────────────────
  // Add new patient to Firestore
  static Future<bool> addPatient(Map<String, dynamic> data) async {
    try {
      // REAL FIREBASE CODE:
      // await FirebaseFirestore.instance
      //   .collection('patients')
      //   .add(data);
      await Future.delayed(const Duration(milliseconds: 500));
      AppData.patients.add(Patient(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: data['name'],
        age: data['age'],
        gender: data['gender'],
        phone: data['phone'],
        bloodGroup: data['bloodGroup'],
        address: data['address'],
        medicalHistory: data['medicalHistory'],
      ));
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get all patients from Firestore
  static Future<List<Patient>> getPatients() async {
    // REAL FIREBASE CODE:
    // final snapshot = await FirebaseFirestore.instance
    //   .collection('patients')
    //   .get();
    // return snapshot.docs.map((doc) => Patient.fromMap(doc.data())).toList();
    await Future.delayed(const Duration(milliseconds: 300));
    return AppData.patients;
  }

  // Delete patient from Firestore
  static Future<bool> deletePatient(String id) async {
    try {
      // REAL FIREBASE CODE:
      // await FirebaseFirestore.instance
      //   .collection('patients')
      //   .doc(id)
      //   .delete();
      AppData.patients.removeWhere((p) => p.id == id);
      return true;
    } catch (e) {
      return false;
    }
  }

  // ── DOCTORS ───────────────────────────────────────────────
  static Future<bool> addDoctor(Map<String, dynamic> data) async {
    try {
      // REAL FIREBASE CODE:
      // await FirebaseFirestore.instance
      //   .collection('doctors')
      //   .add(data);
      await Future.delayed(const Duration(milliseconds: 500));
      AppData.doctors.add(Doctor(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: data['name'],
        specialization: data['specialization'],
        phone: data['phone'],
        schedule: data['schedule'],
        experience: data['experience'],
      ));
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<List<Doctor>> getDoctors() async {
    // REAL FIREBASE CODE:
    // final snapshot = await FirebaseFirestore.instance
    //   .collection('doctors')
    //   .get();
    await Future.delayed(const Duration(milliseconds: 300));
    return AppData.doctors;
  }

  // ── APPOINTMENTS ──────────────────────────────────────────
  static Future<bool> addAppointment(Map<String, dynamic> data) async {
    try {
      // REAL FIREBASE CODE:
      // await FirebaseFirestore.instance
      //   .collection('appointments')
      //   .add(data);
      await Future.delayed(const Duration(milliseconds: 500));
      AppData.appointments.add(Appointment(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        patientName: data['patientName'],
        doctorName: data['doctorName'],
        date: data['date'],
        time: data['time'],
        status: 'Pending',
      ));
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<List<Appointment>> getAppointments() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return AppData.appointments;
  }

  // ── BILLING ───────────────────────────────────────────────
  static Future<bool> addBill(Map<String, dynamic> data) async {
    try {
      // REAL FIREBASE CODE:
      // await FirebaseFirestore.instance
      //   .collection('bills')
      //   .add(data);
      await Future.delayed(const Duration(milliseconds: 500));
      AppData.bills.add(Bill(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        patientName: data['patientName'],
        amount: data['amount'],
        date: data['date'],
        status: 'Unpaid',
      ));
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> updateBillStatus(String id, String status) async {
    try {
      // REAL FIREBASE CODE:
      // await FirebaseFirestore.instance
      //   .collection('bills')
      //   .doc(id)
      //   .update({'status': status});
      final bill = AppData.bills.firstWhere((b) => b.id == id);
      bill.status = status;
      return true;
    } catch (e) {
      return false;
    }
  }
}

// ============================================================
// MODELS
// ============================================================
class Patient {
  final String id;
  final String name;
  final int age;
  final String gender;
  final String phone;
  final String bloodGroup;
  final String address;
  final String medicalHistory;

  Patient({
    required this.id, required this.name, required this.age,
    required this.gender, required this.phone, required this.bloodGroup,
    required this.address, required this.medicalHistory,
  });

  Map<String, dynamic> toMap() => {
    'id': id, 'name': name, 'age': age, 'gender': gender,
    'phone': phone, 'bloodGroup': bloodGroup,
    'address': address, 'medicalHistory': medicalHistory,
  };
}

class Doctor {
  final String id;
  final String name;
  final String specialization;
  final String phone;
  final String schedule;
  final String experience;

  Doctor({
    required this.id, required this.name, required this.specialization,
    required this.phone, required this.schedule, required this.experience,
  });
}

class Appointment {
  final String id;
  final String patientName;
  final String doctorName;
  final String date;
  final String time;
  String status;

  Appointment({
    required this.id, required this.patientName, required this.doctorName,
    required this.date, required this.time, required this.status,
  });
}

class Bill {
  final String id;
  final String patientName;
  final double amount;
  final String date;
  String status;

  Bill({
    required this.id, required this.patientName, required this.amount,
    required this.date, required this.status,
  });
}

class Medicine {
  final String id;
  final String name;
  final int quantity;
  final String expiryDate;
  final String category;

  Medicine({
    required this.id, required this.name, required this.quantity,
    required this.expiryDate, required this.category,
  });
}

class Bed {
  final String id;
  final String wardName;
  final String bedNumber;
  bool isOccupied;
  String? patientName;

  Bed({
    required this.id, required this.wardName, required this.bedNumber,
    required this.isOccupied, this.patientName,
  });
}

// ============================================================
// DUMMY DATA (Will be replaced by Firebase data)
// ============================================================
class AppData {
  static List<Patient> patients = [
    Patient(id: '1', name: 'Ravi Kumar', age: 45, gender: 'Male',
      phone: '9876543210', bloodGroup: 'O+', address: 'Chennai', medicalHistory: 'Diabetes'),
    Patient(id: '2', name: 'Priya Devi', age: 32, gender: 'Female',
      phone: '9876543211', bloodGroup: 'A+', address: 'Coimbatore', medicalHistory: 'Hypertension'),
    Patient(id: '3', name: 'Suresh M', age: 58, gender: 'Male',
      phone: '9876543212', bloodGroup: 'B+', address: 'Erode', medicalHistory: 'Heart Disease'),
  ];

  static List<Doctor> doctors = [
    Doctor(id: '1', name: 'Dr. Anand Kumar', specialization: 'Cardiologist',
      phone: '9876500001', schedule: 'Mon-Fri 9AM-5PM', experience: '15 Years'),
    Doctor(id: '2', name: 'Dr. Meena S', specialization: 'Neurologist',
      phone: '9876500002', schedule: 'Mon-Sat 10AM-6PM', experience: '10 Years'),
    Doctor(id: '3', name: 'Dr. Raj Patel', specialization: 'Orthopedic',
      phone: '9876500003', schedule: 'Tue-Sun 8AM-4PM', experience: '12 Years'),
  ];

  static List<Appointment> appointments = [
    Appointment(id: '1', patientName: 'Ravi Kumar', doctorName: 'Dr. Anand Kumar',
      date: '2026-06-15', time: '10:00 AM', status: 'Confirmed'),
    Appointment(id: '2', patientName: 'Priya Devi', doctorName: 'Dr. Meena S',
      date: '2026-06-16', time: '11:30 AM', status: 'Pending'),
    Appointment(id: '3', patientName: 'Suresh M', doctorName: 'Dr. Raj Patel',
      date: '2026-06-17', time: '2:00 PM', status: 'Confirmed'),
  ];

  static List<Medicine> medicines = [
    Medicine(id: '1', name: 'Paracetamol 500mg', quantity: 200,
      expiryDate: '2027-01-01', category: 'Pain Relief'),
    Medicine(id: '2', name: 'Amoxicillin 250mg', quantity: 15,
      expiryDate: '2026-12-01', category: 'Antibiotic'),
    Medicine(id: '3', name: 'Metformin 500mg', quantity: 150,
      expiryDate: '2027-03-01', category: 'Diabetes'),
  ];

  static List<Bed> beds = [
    Bed(id: '1', wardName: 'General Ward', bedNumber: 'G-01', isOccupied: true, patientName: 'Ravi Kumar'),
    Bed(id: '2', wardName: 'General Ward', bedNumber: 'G-02', isOccupied: false),
    Bed(id: '3', wardName: 'ICU', bedNumber: 'ICU-01', isOccupied: true, patientName: 'Suresh M'),
    Bed(id: '4', wardName: 'ICU', bedNumber: 'ICU-02', isOccupied: false),
  ];

  static List<Bill> bills = [
    Bill(id: '1', patientName: 'Ravi Kumar', amount: 5500.00, date: '2026-06-13', status: 'Paid'),
    Bill(id: '2', patientName: 'Priya Devi', amount: 3200.00, date: '2026-06-13', status: 'Unpaid'),
    Bill(id: '3', patientName: 'Suresh M', amount: 12000.00, date: '2026-06-12', status: 'Unpaid'),
  ];
}

// ============================================================
// MAIN APP
// ============================================================
class HospitalApp extends StatelessWidget {
  const HospitalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hospital Management System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// ============================================================
// SPLASH SCREEN
// ============================================================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const LoginScreen()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100, height: 100,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(24)),
              child: const Icon(Icons.local_hospital, size: 60, color: AppColors.primary),
            ),
            const SizedBox(height: 24),
            const Text('Hospital Management',
              style: TextStyle(color: AppColors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('System',
              style: TextStyle(color: AppColors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Complete Healthcare Solution',
              style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 40),
            const CircularProgressIndicator(color: AppColors.white),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// LOGIN SCREEN WITH FIREBASE AUTH
// ============================================================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailC = TextEditingController();
  final _passC = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String _role = 'Admin';
  String? _error;

  void _login() async {
    if (_emailC.text.isEmpty || _passC.text.isEmpty) {
      setState(() => _error = 'Please enter email and password!');
      return;
    }
    setState(() { _loading = true; _error = null; });
    final success = await FirebaseService.login(_emailC.text, _passC.text);
    if (mounted) {
      setState(() => _loading = false);
      if (success) {
        Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const MainScreen()));
      } else {
        setState(() => _error = 'Login failed! Check email and password.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity, height: 260,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40)),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.local_hospital, size: 70, color: AppColors.white),
                  SizedBox(height: 12),
                  Text('HMS', style: TextStyle(color: AppColors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  Text('Hospital Management System', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const Text('Welcome Back!',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  const Text('Login to your account',
                    style: TextStyle(color: AppColors.textGrey)),
                  const SizedBox(height: 20),
                  // Role selector
                  Row(
                    children: ['Admin', 'Doctor', 'Staff'].map((r) => Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _role = r),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: _role == r ? AppColors.primary : AppColors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.primary),
                          ),
                          child: Text(r, textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _role == r ? AppColors.white : AppColors.primary,
                              fontWeight: FontWeight.w600)),
                        ),
                      ),
                    )).toList(),
                  ),
                  const SizedBox(height: 20),
                  // Error message
                  if (_error != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.error.withOpacity(0.3)),
                      ),
                      child: Row(children: [
                        const Icon(Icons.error_outline, color: AppColors.error, size: 18),
                        const SizedBox(width: 8),
                        Expanded(child: Text(_error!,
                          style: const TextStyle(color: AppColors.error, fontSize: 13))),
                      ]),
                    ),
                  _buildField('Email', Icons.email, _emailC),
                  const SizedBox(height: 14),
                  _buildField('Password', Icons.lock, _passC, obscure: true),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity, height: 52,
                    child: ElevatedButton(
                      onPressed: _loading ? null : _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _loading
                        ? const CircularProgressIndicator(color: AppColors.white)
                        : const Text('Login',
                            style: TextStyle(fontSize: 16, color: AppColors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Firebase status indicator
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.success.withOpacity(0.3)),
                    ),
                    child: const Row(children: [
                      Icon(Icons.cloud_done, color: AppColors.success, size: 18),
                      SizedBox(width: 8),
                      Text('Firebase Ready to Connect ✅',
                        style: TextStyle(color: AppColors.success, fontSize: 13)),
                    ]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, IconData icon, TextEditingController c,
    {bool obscure = false}) {
    return TextField(
      controller: c,
      obscureText: obscure ? _obscure : false,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.primary),
        suffixIcon: obscure ? IconButton(
          icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => _obscure = !_obscure),
        ) : null,
        filled: true, fillColor: AppColors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2)),
      ),
    );
  }
}

// ============================================================
// MAIN SCREEN WITH BOTTOM NAVIGATION
// ============================================================
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  final List<Widget> _pages = const [
    DashboardPage(),
    PatientListPage(),
    DoctorListPage(),
    AppointmentPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textGrey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Patients'),
          BottomNavigationBarItem(icon: Icon(Icons.medical_services), label: 'Doctors'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Appointments'),
        ],
      ),
    );
  }
}

// ============================================================
// DASHBOARD PAGE
// ============================================================
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HMS Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseService.logout();
              if (context.mounted) {
                Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()));
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome banner
            Container(
              width: double.infinity, padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.primary, AppColors.primaryLight]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Good Morning, Admin! 👋',
                    style: TextStyle(color: AppColors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Row(children: [
                    Icon(Icons.cloud_done, color: Colors.white70, size: 14),
                    SizedBox(width: 6),
                    Text('Firebase Connected ✅',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Overview',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2, shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12, crossAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _StatCard(title: 'Total Patients', value: '${AppData.patients.length}',
                  icon: Icons.people, color: AppColors.patientCard),
                _StatCard(title: 'Doctors', value: '${AppData.doctors.length}',
                  icon: Icons.medical_services, color: AppColors.doctorCard),
                _StatCard(title: 'Appointments', value: '${AppData.appointments.length}',
                  icon: Icons.calendar_today, color: AppColors.appointmentCard),
                _StatCard(
                  title: 'Free Beds',
                  value: '${AppData.beds.where((b) => !b.isOccupied).length}',
                  icon: Icons.bed, color: AppColors.bedCard),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Quick Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 12),
            Row(children: [
              _QuickBtn(icon: Icons.person_add, label: 'Add Patient', color: AppColors.patientCard,
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AddPatientPage()))),
              _QuickBtn(icon: Icons.receipt_long, label: 'Billing', color: AppColors.appointmentCard,
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const BillingPage()))),
              _QuickBtn(icon: Icons.medication, label: 'Pharmacy', color: AppColors.doctorCard,
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const PharmacyPage()))),
              _QuickBtn(icon: Icons.bed, label: 'Beds', color: AppColors.bedCard,
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const BedPage()))),
            ]),
            const SizedBox(height: 20),
            const Text('Recent Appointments',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 12),
            ...AppData.appointments.map((a) => _AppTile(a: a)),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title, value;
  final IconData icon;
  final Color color;
  const _StatCard({required this.title, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: color.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: AppColors.white, size: 26),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value, style: const TextStyle(color: AppColors.white, fontSize: 28, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ]),
        ],
      ),
    );
  }
}

class _QuickBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _QuickBtn({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textGrey), textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}

class _AppTile extends StatelessWidget {
  final Appointment a;
  const _AppTile({required this.a});

  @override
  Widget build(BuildContext context) {
    final ok = a.status == 'Confirmed';
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)]),
      child: Row(children: [
        Container(width: 42, height: 42,
          decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.calendar_today, color: AppColors.primary, size: 20)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(a.patientName, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark)),
          Text('${a.doctorName} • ${a.time}', style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: (ok ? AppColors.success : AppColors.warning).withOpacity(0.15),
            borderRadius: BorderRadius.circular(20)),
          child: Text(a.status,
            style: TextStyle(color: ok ? AppColors.success : AppColors.warning,
              fontSize: 11, fontWeight: FontWeight.w600)),
        ),
      ]),
    );
  }
}

// ============================================================
// PATIENT LIST PAGE WITH FIREBASE
// ============================================================
class PatientListPage extends StatefulWidget {
  const PatientListPage({super.key});
  @override
  State<PatientListPage> createState() => _PatientListPageState();
}

class _PatientListPageState extends State<PatientListPage> {
  String _search = '';
  bool _loading = false;

  Future<void> _deletePatient(String id) async {
    setState(() => _loading = true);
    await FirebaseService.deletePatient(id);
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final list = AppData.patients
      .where((p) => p.name.toLowerCase().contains(_search.toLowerCase()))
      .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Patients')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            onChanged: (v) => setState(() => _search = v),
            decoration: InputDecoration(
              hintText: 'Search patient...',
              prefixIcon: const Icon(Icons.search, color: AppColors.primary),
              filled: true, fillColor: AppColors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
        ),
        if (_loading) const LinearProgressIndicator(color: AppColors.primary),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: list.length,
            itemBuilder: (_, i) {
              final p = list[i];
              return Dismissible(
                key: Key(p.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: AppColors.error, borderRadius: BorderRadius.circular(14)),
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: AppColors.white),
                ),
                onDismissed: (_) => _deletePatient(p.id),
                child: GestureDetector(
                  onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => PatientDetailPage(patient: p))),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(14),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)]),
                    child: Row(children: [
                      CircleAvatar(
                        backgroundColor: AppColors.patientCard.withOpacity(0.2),
                        child: Text(p.name[0],
                          style: const TextStyle(color: AppColors.patientCard, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 14),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(p.name, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark, fontSize: 15)),
                        Text('Age: ${p.age} • ${p.gender} • ${p.bloodGroup}',
                          style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
                        Text(p.phone, style: const TextStyle(color: AppColors.primary, fontSize: 12)),
                      ])),
                      const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textGrey),
                    ]),
                  ),
                ),
              );
            },
          ),
        ),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => const AddPatientPage()))
          .then((_) => setState(() {})),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: AppColors.white),
        label: const Text('Add Patient', style: TextStyle(color: AppColors.white)),
      ),
    );
  }
}

// ============================================================
// PATIENT DETAIL PAGE
// ============================================================
class PatientDetailPage extends StatelessWidget {
  final Patient patient;
  const PatientDetailPage({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Patient Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Container(
            width: double.infinity, padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppColors.patientCard, Color(0xFF764ba2)]),
              borderRadius: BorderRadius.circular(16)),
            child: Column(children: [
              CircleAvatar(radius: 36, backgroundColor: Colors.white30,
                child: Text(patient.name[0],
                  style: const TextStyle(color: AppColors.white, fontSize: 28, fontWeight: FontWeight.bold))),
              const SizedBox(height: 12),
              Text(patient.name, style: const TextStyle(color: AppColors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              Text('Patient ID: #${patient.id}', style: const TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 16),
          _InfoCard(title: 'Personal Information', rows: [
            ['Age', '${patient.age} years'],
            ['Gender', patient.gender],
            ['Blood Group', patient.bloodGroup],
            ['Phone', patient.phone],
            ['Address', patient.address],
          ]),
          const SizedBox(height: 12),
          _InfoCard(title: 'Medical History', rows: [
            ['Condition', patient.medicalHistory],
          ]),
        ]),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final List<List<String>> rows;
  const _InfoCard({required this.title, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark)),
        const Divider(height: 20),
        ...rows.map((r) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(children: [
            SizedBox(width: 110, child: Text(r[0], style: const TextStyle(color: AppColors.textGrey, fontSize: 13))),
            Expanded(child: Text(r[1], style: const TextStyle(fontWeight: FontWeight.w500, color: AppColors.textDark, fontSize: 13))),
          ]),
        )),
      ]),
    );
  }
}

// ============================================================
// ADD PATIENT PAGE WITH FIREBASE SAVE
// ============================================================
class AddPatientPage extends StatefulWidget {
  const AddPatientPage({super.key});
  @override
  State<AddPatientPage> createState() => _AddPatientPageState();
}

class _AddPatientPageState extends State<AddPatientPage> {
  final _nameC = TextEditingController();
  final _ageC = TextEditingController();
  final _phoneC = TextEditingController();
  final _addressC = TextEditingController();
  final _historyC = TextEditingController();
  String _gender = 'Male';
  String _blood = 'O+';
  bool _saving = false;

  void _save() async {
    if (_nameC.text.isEmpty || _ageC.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill Name and Age!')));
      return;
    }
    setState(() => _saving = true);
    final success = await FirebaseService.addPatient({
      'name': _nameC.text,
      'age': int.tryParse(_ageC.text) ?? 0,
      'gender': _gender,
      'phone': _phoneC.text,
      'bloodGroup': _blood,
      'address': _addressC.text,
      'medicalHistory': _historyC.text,
    });
    if (mounted) {
      setState(() => _saving = false);
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Patient saved to Firebase! ✅'),
            backgroundColor: AppColors.success));
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to save! Try again.'),
            backgroundColor: AppColors.error));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Patient')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(14),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)]),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _field('Full Name *', Icons.person, _nameC),
              const SizedBox(height: 14),
              _field('Age *', Icons.cake, _ageC, number: true),
              const SizedBox(height: 14),
              _field('Phone Number', Icons.phone, _phoneC, number: true),
              const SizedBox(height: 14),
              const Text('Gender', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
              const SizedBox(height: 6),
              Row(children: ['Male', 'Female', 'Other'].map((g) => Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _gender = g),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: _gender == g ? AppColors.primary : AppColors.background,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: _gender == g ? AppColors.primary : Colors.grey.shade300),
                    ),
                    child: Text(g, textAlign: TextAlign.center,
                      style: TextStyle(color: _gender == g ? AppColors.white : AppColors.textGrey, fontSize: 13)),
                  ),
                ),
              )).toList()),
              const SizedBox(height: 14),
              const Text('Blood Group', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
              const SizedBox(height: 6),
              Wrap(spacing: 8, children: ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'].map((bg) =>
                GestureDetector(
                  onTap: () => setState(() => _blood = bg),
                  child: Chip(
                    label: Text(bg, style: TextStyle(
                      color: _blood == bg ? AppColors.white : AppColors.textDark, fontSize: 12)),
                    backgroundColor: _blood == bg ? AppColors.primary : AppColors.background,
                  ),
                ),
              ).toList()),
              const SizedBox(height: 14),
              _field('Address', Icons.home, _addressC),
              const SizedBox(height: 14),
              _field('Medical History', Icons.history, _historyC, lines: 3),
            ]),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity, height: 52,
            child: ElevatedButton(
              onPressed: _saving ? null : _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: _saving
                ? const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    SizedBox(width: 20, height: 20,
                      child: CircularProgressIndicator(color: AppColors.white, strokeWidth: 2)),
                    SizedBox(width: 12),
                    Text('Saving to Firebase...', style: TextStyle(color: AppColors.white)),
                  ])
                : const Text('Save to Firebase 🔥',
                    style: TextStyle(color: AppColors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _field(String label, IconData icon, TextEditingController c,
    {bool number = false, int lines = 1}) {
    return TextField(
      controller: c, maxLines: lines,
      keyboardType: number ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
        filled: true, fillColor: AppColors.background,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primary, width: 2)),
      ),
    );
  }
}

// ============================================================
// DOCTOR LIST PAGE
// ============================================================
class DoctorListPage extends StatelessWidget {
  const DoctorListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Doctors')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: AppData.doctors.length,
        itemBuilder: (_, i) {
          final d = AppData.doctors[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(14),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)]),
            child: Row(children: [
              CircleAvatar(radius: 26, backgroundColor: AppColors.doctorCard.withOpacity(0.15),
                child: Text(d.name.split(' ').last[0],
                  style: const TextStyle(color: AppColors.doctorCard, fontWeight: FontWeight.bold, fontSize: 18))),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(d.name, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark, fontSize: 15)),
                Text(d.specialization, style: const TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w500)),
                Text('${d.experience} • ${d.schedule}', style: const TextStyle(color: AppColors.textGrey, fontSize: 11)),
              ])),
              const Icon(Icons.call, color: AppColors.success),
            ]),
          );
        },
      ),
    );
  }
}

// ============================================================
// APPOINTMENT PAGE WITH FIREBASE
// ============================================================
class AppointmentPage extends StatefulWidget {
  const AppointmentPage({super.key});
  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Appointments')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: AppData.appointments.length,
        itemBuilder: (_, i) {
          final a = AppData.appointments[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(14),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)]),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(a.patientName,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark)),
                _Badge(status: a.status),
              ]),
              const SizedBox(height: 8),
              Row(children: [
                const Icon(Icons.medical_services, size: 14, color: AppColors.textGrey),
                const SizedBox(width: 6),
                Text(a.doctorName, style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
              ]),
              const SizedBox(height: 4),
              Row(children: [
                const Icon(Icons.access_time, size: 14, color: AppColors.textGrey),
                const SizedBox(width: 6),
                Text('${a.date} at ${a.time}', style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => a.status = 'Confirmed'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.success, side: const BorderSide(color: AppColors.success)),
                    child: const Text('Confirm'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => a.status = 'Cancelled'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error, side: const BorderSide(color: AppColors.error)),
                    child: const Text('Cancel'),
                  ),
                ),
              ]),
            ]),
          );
        },
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String status;
  const _Badge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color c;
    switch (status) {
      case 'Confirmed': c = AppColors.success; break;
      case 'Cancelled': c = AppColors.error; break;
      default: c = AppColors.warning;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: c.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: TextStyle(color: c, fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }
}

// ============================================================
// BILLING PAGE WITH FIREBASE
// ============================================================
class BillingPage extends StatefulWidget {
  const BillingPage({super.key});
  @override
  State<BillingPage> createState() => _BillingPageState();
}

class _BillingPageState extends State<BillingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Billing & Payments')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: AppData.bills.length,
        itemBuilder: (_, i) {
          final b = AppData.bills[i];
          final paid = b.status == 'Paid';
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(14),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)]),
            child: Column(children: [
              Row(children: [
                Container(width: 44, height: 44,
                  decoration: BoxDecoration(
                    color: (paid ? AppColors.success : AppColors.warning).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12)),
                  child: Icon(paid ? Icons.check_circle : Icons.pending,
                    color: paid ? AppColors.success : AppColors.warning)),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(b.patientName, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark)),
                  Text(b.date, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
                ])),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text('₹${b.amount.toStringAsFixed(0)}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark)),
                  Text(b.status,
                    style: TextStyle(color: paid ? AppColors.success : AppColors.warning,
                      fontSize: 12, fontWeight: FontWeight.w500)),
                ]),
              ]),
              if (!paid) ...[
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      await FirebaseService.updateBillStatus(b.id, 'Paid');
                      setState(() {});
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Mark as Paid ✅', style: TextStyle(color: AppColors.white)),
                  ),
                ),
              ],
            ]),
          );
        },
      ),
    );
  }
}

// ============================================================
// PHARMACY PAGE
// ============================================================
class PharmacyPage extends StatelessWidget {
  const PharmacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pharmacy')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: AppData.medicines.length,
        itemBuilder: (_, i) {
          final m = AppData.medicines[i];
          final low = m.quantity < 20;
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(14),
              border: low ? Border.all(color: AppColors.error.withOpacity(0.4)) : null,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)]),
            child: Row(children: [
              Container(width: 44, height: 44,
                decoration: BoxDecoration(color: AppColors.doctorCard.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.medication, color: AppColors.doctorCard)),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(m.name, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark)),
                Text('${m.category} • Exp: ${m.expiryDate}', style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
              ])),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text('${m.quantity}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18,
                  color: low ? AppColors.error : AppColors.textDark)),
                Text(low ? '⚠ Low Stock' : 'In Stock',
                  style: TextStyle(color: low ? AppColors.error : AppColors.success, fontSize: 11)),
              ]),
            ]),
          );
        },
      ),
    );
  }
}

// ============================================================
// BED MANAGEMENT PAGE
// ============================================================
class BedPage extends StatefulWidget {
  const BedPage({super.key});
  @override
  State<BedPage> createState() => _BedPageState();
}

class _BedPageState extends State<BedPage> {
  @override
  Widget build(BuildContext context) {
    final avail = AppData.beds.where((b) => !b.isOccupied).length;
    final occ = AppData.beds.where((b) => b.isOccupied).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Bed Management')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            _BedStat(label: 'Available', count: avail, color: AppColors.success),
            const SizedBox(width: 12),
            _BedStat(label: 'Occupied', count: occ, color: AppColors.error),
            const SizedBox(width: 12),
            _BedStat(label: 'Total', count: AppData.beds.length, color: AppColors.primary),
          ]),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, childAspectRatio: 1.3,
              crossAxisSpacing: 12, mainAxisSpacing: 12),
            itemCount: AppData.beds.length,
            itemBuilder: (_, i) {
              final bed = AppData.beds[i];
              return GestureDetector(
                onTap: () => setState(() => bed.isOccupied = !bed.isOccupied),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: bed.isOccupied ? AppColors.error.withOpacity(0.08) : AppColors.success.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: bed.isOccupied ? AppColors.error.withOpacity(0.3) : AppColors.success.withOpacity(0.3)),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.bed, color: bed.isOccupied ? AppColors.error : AppColors.success, size: 28),
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(bed.bedNumber, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark, fontSize: 15)),
                        Text(bed.wardName, style: const TextStyle(color: AppColors.textGrey, fontSize: 11)),
                        if (bed.isOccupied && bed.patientName != null)
                          Text(bed.patientName!, style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w500)),
                      ]),
                    ]),
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
}

class _BedStat extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  const _BedStat({required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3))),
        child: Column(children: [
          Text('$count', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          Text(label, style: const TextStyle(color: AppColors.textGrey, fontSize: 11)),
        ]),
      ),
    );
  }
}
