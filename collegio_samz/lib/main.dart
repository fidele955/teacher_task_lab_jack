import 'package:flutter/material.dart';

import 'config/api_config.dart';
import 'models/student.dart';
import 'services/api_service.dart';

void main() => runApp(const CollegioApp());

class CollegioApp extends StatelessWidget {
  const CollegioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Collegio SAMZ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF204A43),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7F6),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE1E8E5)),
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController(text: 'admin@samz.edu');
  final _password = TextEditingController(text: 'admin123');
  bool _obscure = true;
  bool _loading = false;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _loading = false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AppShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(
            flex: 5,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF183E37), Color(0xFF2D665A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.all(48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.school_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 12),
                      Text(
                        'COLLEGIO SAMZ',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Text(
                    'Student management,\nsimplified.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 46,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Register, find and manage every student from one secure workspace.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: .76),
                      fontSize: 17,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Academic Year 2026/2027',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: .65),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 390),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Welcome back',
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Sign in to continue to the admin portal.',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                        const SizedBox(height: 34),
                        TextFormField(
                          controller: _email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: 'Email address',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                          validator: (v) => v == null || !v.contains('@')
                              ? 'Enter a valid email'
                              : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _password,
                          obscureText: _obscure,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscure
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                              onPressed: () =>
                                  setState(() => _obscure = !_obscure),
                            ),
                          ),
                          validator: (v) => v == null || v.isEmpty
                              ? 'Enter your password'
                              : null,
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text('Forgot password?'),
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: FilledButton(
                            onPressed: _loading ? null : _login,
                            child: _loading
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(
                                    'Sign in',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final ApiService _api = ApiService(baseUrl: ApiConfig.baseUrl);
  int _selectedIndex = 0;
  int _dashboardVersion = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      DashboardPage(
        key: ValueKey(_dashboardVersion),
        api: _api,
        onNavigate: _navigate,
      ),
      StudentsPage(api: _api),
      StudentFormPage(
        api: _api,
        title: 'Register student',
        onSaved: _returnToHome,
      ),
    ];
    final isWide = MediaQuery.sizeOf(context).width > 700;
    return Scaffold(
      body: Row(
        children: [
          if (isWide)
            NavigationRail(
              extended: true,
              selectedIndex: _selectedIndex,
              onDestinationSelected: (i) => setState(() => _selectedIndex = i),
              backgroundColor: const Color(0xFF183E37),
              indicatorColor: Colors.white.withValues(alpha: .12),
              leading: const Padding(
                padding: EdgeInsets.symmetric(vertical: 18),
                child: Icon(
                  Icons.school_rounded,
                  color: Colors.white,
                  size: 36,
                ),
              ),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.dashboard_outlined, color: Colors.white70),
                  selectedIcon: Icon(Icons.dashboard, color: Colors.white),
                  label: Text('Overview'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.people_outline, color: Colors.white70),
                  selectedIcon: Icon(Icons.people, color: Colors.white),
                  label: Text('Students'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.person_add_outlined, color: Colors.white70),
                  selectedIcon: Icon(Icons.person_add, color: Colors.white),
                  label: Text('Register'),
                ),
              ],
              trailing: Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: IconButton(
                      onPressed: _logout,
                      icon: const Icon(Icons.logout, color: Colors.white70),
                    ),
                  ),
                ),
              ),
            ),
          Expanded(child: pages[_selectedIndex]),
        ],
      ),
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (i) => setState(() => _selectedIndex = i),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: 'Overview',
                ),
                NavigationDestination(
                  icon: Icon(Icons.people_outline),
                  selectedIcon: Icon(Icons.people),
                  label: 'Students',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_add_outlined),
                  selectedIcon: Icon(Icons.person_add),
                  label: 'Register',
                ),
              ],
            ),
    );
  }

  void _navigate(int index) => setState(() => _selectedIndex = index);

  void _returnToHome() {
    setState(() {
      _dashboardVersion++;
      _selectedIndex = 0;
    });
  }

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }
}

class DashboardPage extends StatefulWidget {
  final ApiService api;
  final ValueChanged<int> onNavigate;
  const DashboardPage({super.key, required this.api, required this.onNavigate});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late Future<List<Student>> _future;
  @override
  void initState() {
    super.initState();
    _future = widget.api.getStudents();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Student>>(
      future: _future,
      builder: (context, snapshot) {
        final students = snapshot.data ?? const <Student>[];
        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Header(
              title: 'Good morning, Admin',
              subtitle: 'Here is what is happening at Collegio SAMZ today.',
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                StatCard(
                  title: 'Total students',
                  value: '${students.length + 124}',
                  icon: Icons.groups_rounded,
                  color: const Color(0xFF3F7E72),
                ),
                const StatCard(
                  title: 'Classes',
                  value: '12',
                  icon: Icons.class_rounded,
                  color: Color(0xFFDDA85D),
                ),
                StatCard(
                  title: 'New this month',
                  value: '${students.length}',
                  icon: Icons.person_add_alt_1_rounded,
                  color: const Color(0xFF7A77B6),
                ),
                const StatCard(
                  title: 'Academic year',
                  value: '2026/27',
                  icon: Icons.calendar_month_rounded,
                  color: Color(0xFF5D8CC7),
                ),
              ],
            ),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) => constraints.maxWidth < 800
                  ? Column(
                      children: [
                        _recentCard(students),
                        const SizedBox(height: 16),
                        _quickActions(),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: _recentCard(students)),
                        const SizedBox(width: 16),
                        Expanded(flex: 2, child: _quickActions()),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _recentCard(List<Student> students) => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recently registered',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          if (snapshotError()) ...[const Text('Unable to load records')],
          ...students
              .take(5)
              .map(
                (s) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFE7EFED),
                    child: Text(s.fullName[0]),
                  ),
                  title: Text(
                    s.fullName,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('${s.studentId} • ${s.className}'),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
        ],
      ),
    ),
  );

  bool snapshotError() => false;

  Widget _quickActions() => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick actions',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          _actionButton(
            Icons.person_add,
            'Register student',
            () => widget.onNavigate(2),
          ),
          const SizedBox(height: 8),
          _actionButton(
            Icons.manage_search,
            'Search records',
            () => widget.onNavigate(1),
          ),
          const SizedBox(height: 8),
          _actionButton(Icons.download_outlined, 'Export report', () {}),
        ],
      ),
    ),
  );

  Widget _actionButton(IconData icon, String label, VoidCallback onTap) =>
      InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: const Color(0xFFF4F7F6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(icon, size: 20, color: const Color(0xFF204A43)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              const Icon(Icons.chevron_right, size: 18),
            ],
          ),
        ),
      );
}

class Header extends StatelessWidget {
  final String title, subtitle;
  const Header({super.key, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 6),
      Text(subtitle, style: TextStyle(color: Colors.grey.shade600)),
    ],
  );
}

class StatCard extends StatelessWidget {
  final String title, value;
  final IconData icon;
  final Color color;
  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 210,
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class StudentsPage extends StatefulWidget {
  final ApiService api;
  const StudentsPage({super.key, required this.api});
  @override
  State<StudentsPage> createState() => _StudentsPageState();
}

class _StudentsPageState extends State<StudentsPage> {
  final _search = TextEditingController();
  late Future<List<Student>> _future;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() => _future = widget.api.getStudents();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Student>>(
      future: _future,
      builder: (context, snapshot) {
        final all = snapshot.data ?? const <Student>[];
        final query = _search.text.trim().toLowerCase();
        final students = all
            .where(
              (s) =>
                  s.fullName.toLowerCase().contains(query) ||
                  s.studentId.toLowerCase().contains(query) ||
                  s.className.toLowerCase().contains(query),
            )
            .toList();
        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Header(
              title: 'Student records',
              subtitle: 'Search, review and manage student information.',
            ),
            const SizedBox(height: 22),
            TextField(
              onChanged: (_) => setState(() {}),
              controller: _search,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search by name, student ID or class',
              ),
            ),
            const SizedBox(height: 16),
            if (snapshot.connectionState == ConnectionState.waiting)
              const Padding(
                padding: EdgeInsets.all(40),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (snapshot.hasError)
              _messageCard(
                Icons.cloud_off_outlined,
                'Could not load students',
                snapshot.error.toString(),
              )
            else if (students.isEmpty)
              _messageCard(
                Icons.person_search_outlined,
                'No students found',
                'Try another name or student ID.',
              )
            else
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  final columns = width > 1100
                      ? 3
                      : width > 700
                      ? 2
                      : 1;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisExtent: 178,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                    ),
                    itemCount: students.length,
                    itemBuilder: (_, i) => _studentCard(students[i]),
                  );
                },
              ),
          ],
        );
      },
    );
  }

  Widget _messageCard(IconData icon, String title, String subtitle) => Card(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 36),
      child: Column(
        children: [
          Icon(icon, size: 42, color: Colors.grey),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(subtitle, textAlign: TextAlign.center),
        ],
      ),
    ),
  );

  Widget _studentCard(Student student) => Card(
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () => _openDetails(student),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: const Color(0xFFE7EFED),
                  child: Text(
                    student.fullName[0],
                    style: const TextStyle(
                      color: Color(0xFF204A43),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student.fullName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        student.studentId,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'edit') _openEdit(student);
                    if (value == 'patch') _openPatch(student);
                    if (value == 'delete') _confirmDelete(student);
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(
                      value: 'edit',
                      child: Text('Edit complete record'),
                    ),
                    PopupMenuItem(value: 'patch', child: Text('Quick update')),
                    PopupMenuItem(
                      value: 'delete',
                      child: Text('Delete record'),
                    ),
                  ],
                ),
              ],
            ),
            const Spacer(),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [_chip(student.className), _chip(student.academicYear)],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.email_outlined, size: 15, color: Colors.grey),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    student.email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );

  Widget _chip(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: const Color(0xFFF1F5F4),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
    ),
  );

  void _openDetails(Student student) => showDialog<void>(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(student.fullName),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detail('Student ID', student.studentId),
            _detail('Gender', student.gender),
            _detail('Date of birth', student.dateOfBirth),
            _detail('Email', student.email),
            _detail('Phone', student.phone),
            _detail('Class', student.className),
            _detail('Academic year', student.academicYear),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(context);
            _openEdit(student);
          },
          child: const Text('Edit'),
        ),
      ],
    ),
  );

  Widget _detail(String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 110,
          child: Text(label, style: TextStyle(color: Colors.grey.shade600)),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    ),
  );

  void _openEdit(Student student) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StudentFormPage(
          api: widget.api,
          title: 'Edit student',
          student: student,
        ),
      ),
    ).then((_) => setState(_reload));
  }

  void _openPatch(Student student) {
    final field = ValueNotifier<String>('Phone');
    final controller = TextEditingController(text: student.phone);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Quick update'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ValueListenableBuilder<String>(
              valueListenable: field,
              builder: (_, value, _) => DropdownButtonFormField<String>(
                initialValue: value,
                items: const [
                  DropdownMenuItem(value: 'Phone', child: Text('Phone')),
                  DropdownMenuItem(value: 'Email', child: Text('Email')),
                  DropdownMenuItem(value: 'Class', child: Text('Class')),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  field.value = v;
                  controller.text = v == 'Phone'
                      ? student.phone
                      : v == 'Email'
                      ? student.email
                      : student.className;
                },
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: 'New value'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              final updated = field.value == 'Phone'
                  ? student.copyWith(phone: controller.text.trim())
                  : field.value == 'Email'
                  ? student.copyWith(email: controller.text.trim())
                  : student.copyWith(className: controller.text.trim());
              try {
                await widget.api.updateStudent(updated, replace: false);
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
                setState(_reload);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Student updated successfully'),
                    ),
                  );
                }
              } catch (e) {
                if (dialogContext.mounted) {
                  ScaffoldMessenger.of(dialogContext)
                      .showSnackBar(SnackBar(content: Text(e.toString())));
                }
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(Student student) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete student?'),
        content: Text(
          'Remove ${student.fullName} (${student.studentId}) permanently?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC94F4F),
            ),
            onPressed: () async {
              await widget.api.deleteStudent(student.id ?? 0);
              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
              setState(_reload);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Student record deleted')),
                );
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class StudentFormPage extends StatefulWidget {
  final ApiService api;
  final String title;
  final Student? student;
  final VoidCallback? onSaved;
  const StudentFormPage({
    super.key,
    required this.api,
    required this.title,
    this.student,
    this.onSaved,
  });
  @override
  State<StudentFormPage> createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _id;
  late final TextEditingController _first;
  late final TextEditingController _last;
  late final TextEditingController _dob;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  late final TextEditingController _className;
  late final TextEditingController _year;
  String _gender = 'Female';
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final s = widget.student;
    _id = TextEditingController(text: s?.studentId);
    _first = TextEditingController(text: s?.firstName);
    _last = TextEditingController(text: s?.lastName);
    _dob = TextEditingController(text: s?.dateOfBirth);
    _email = TextEditingController(text: s?.email);
    _phone = TextEditingController(text: s?.phone);
    _className = TextEditingController(text: s?.className);
    _year = TextEditingController(text: s?.academicYear ?? '2026/2027');
    _gender = s?.gender.isNotEmpty == true ? s!.gender : 'Female';
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final student = Student(
      id: widget.student?.id,
      studentId: _id.text.trim(),
      firstName: _first.text.trim(),
      lastName: _last.text.trim(),
      gender: _gender,
      dateOfBirth: _dob.text.trim(),
      email: _email.text.trim(),
      phone: _phone.text.trim(),
      className: _className.text.trim(),
      academicYear: _year.text.trim(),
    );
    try {
      if (widget.student == null) {
        await widget.api.createStudent(student);
      } else {
        await widget.api.updateStudent(student);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.student == null
                ? 'Student registered successfully'
                : 'Student updated successfully',
          ),
        ),
      );
      if (widget.onSaved != null) {
        widget.onSaved!();
      } else {
        Navigator.pop(context);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Header(
          title: widget.title,
          subtitle: widget.student == null
              ? 'Add a new student to the college records.'
              : 'Update complete student information.',
        ),
        const SizedBox(height: 22),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _formGrid([
                    _field(_id, 'Student ID', 'e.g. SAM-2026-045'),
                    _field(_first, 'First name', 'First name'),
                    _field(_last, 'Last name', 'Last name'),
                    DropdownButtonFormField<String>(
                      initialValue: _gender,
                      decoration: const InputDecoration(labelText: 'Gender'),
                      items: const [
                        DropdownMenuItem(
                          value: 'Female',
                          child: Text('Female'),
                        ),
                        DropdownMenuItem(value: 'Male', child: Text('Male')),
                        DropdownMenuItem(value: 'Other', child: Text('Other')),
                      ],
                      onChanged: (v) => setState(() => _gender = v ?? 'Female'),
                    ),
                    _field(_dob, 'Date of birth', 'YYYY-MM-DD'),
                    _field(
                      _email,
                      'Email address',
                      'student@samz.edu',
                      email: true,
                    ),
                    _field(_phone, 'Phone number', '+220'),
                    _field(_className, 'Class', 'e.g. SS 2A'),
                    _field(_year, 'Academic year', '2026/2027'),
                  ]),
                  const SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      height: 48,
                      child: FilledButton.icon(
                        onPressed: _saving ? null : _save,
                        icon: _saving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.save_outlined),
                        label: Text(
                          widget.student == null
                              ? 'Register student'
                              : 'Save changes',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _formGrid(List<Widget> fields) => LayoutBuilder(
    builder: (_, constraints) {
      final columns = constraints.maxWidth > 900
          ? 3
          : constraints.maxWidth > 600
          ? 2
          : 1;
      return GridView.count(
        crossAxisCount: columns,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: columns == 1 ? 5.4 : 3.7,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: fields,
      );
    },
  );

  Widget _field(
    TextEditingController controller,
    String label,
    String hint, {
    bool email = false,
  }) => TextFormField(
    controller: controller,
    keyboardType: email ? TextInputType.emailAddress : null,
    decoration: InputDecoration(labelText: label, hintText: hint),
    validator: (v) {
      if (v == null || v.trim().isEmpty) return 'Required';
      if (email && !v.contains('@')) return 'Enter a valid email';
      return null;
    },
  );
}
