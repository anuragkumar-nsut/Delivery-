import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const ink = Color(0xff211911),
    paper = Color(0xfffffaee),
    sun = Color(0xffffdc48),
    red = Color(0xffba3018);
const key = String.fromEnvironment('FIREBASE_API_KEY');
void main() => runApp(const Emberlane());

class Emberlane extends StatelessWidget {
  const Emberlane({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Emberlane • Bengaluru',
    theme: ThemeData(
      fontFamily: 'Archivo',
      scaffoldBackgroundColor: paper,
      colorScheme: ColorScheme.fromSeed(
        seedColor: red,
        primary: red,
        surface: paper,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    ),
    home: const Home(),
  );
}

Text label(
  String s,
  double size, {
  Color color = ink,
  int weight = 700,
  double spacing = 0,
  double height = 1.15,
}) => Text(
  s,
  style: TextStyle(
    fontSize: size,
    color: color,
    fontWeight: FontWeight.values[weight ~/ 100 - 1],
    fontVariations: [FontVariation('wght', weight.toDouble())],
    letterSpacing: spacing,
    height: height,
  ),
);
Widget gap(double n) => SizedBox(width: n, height: n);
Widget pill(String title, VoidCallback? tap, {bool arrow = false}) =>
    FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: ink,
        padding: EdgeInsets.symmetric(
          horizontal: arrow ? 22 : 17,
          vertical: arrow ? 18 : 13,
        ),
      ),
      onPressed: tap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          label(title, arrow ? 16 : 14, color: paper),
          if (arrow) ...[
            gap(12),
            const Icon(Icons.arrow_forward_rounded, color: paper, size: 20),
          ],
        ],
      ),
    );

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final selectionKey = GlobalKey();
  static const dishes = [
    (
      'Chicken Dum Biryani',
      'Saffron rice, fried onions and mint raita',
      249,
      false,
    ),
    ('Paneer Tikka', 'Charred peppers and mint chutney', 199, true),
    (
      'Chicken Kathi Roll',
      'Flaky paratha, spiced chicken and onions',
      159,
      false,
    ),
    ('Veg Dum Biryani', 'Garden vegetables, basmati and mint', 209, true),
    ('Gulab Jamun', 'Three warm pieces with pistachios', 89, true),
  ];
  int selectedDish = 0, filter = 0;
  int get price => dishes[selectedDish].$3;
  Widget menu(double width) {
    final columns = width >= 760
        ? 3
        : width >= 320
        ? 2
        : 1;
    final cardWidth = (width - 14 * (columns - 1)) / columns;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gap(32),
        const Divider(color: Color(0xffd6cbb8)),
        gap(22),
        label('FROM THE KITCHEN', 12, color: red, spacing: 1.5, weight: 800),
        gap(7),
        label('Pick your dish', 30, weight: 900, spacing: -1.2),
        gap(12),
        Wrap(
          spacing: 8,
          children: [
            for (int i = 0; i < 3; i++)
              ChoiceChip(
                showCheckmark: false,
                selectedColor: ink,
                backgroundColor: paper,
                shape: const StadiumBorder(),
                selected: filter == i,
                onSelected: (_) => setState(() => filter = i),
                label: label(
                  ['All', 'Veg', 'Non-veg'][i],
                  13,
                  color: filter == i ? paper : ink,
                ),
              ),
          ],
        ),
        gap(14),
        Wrap(
          spacing: 14,
          runSpacing: 16,
          children: [
            for (int i in [1, 2, 3, 4, 0])
              if (filter == 0 || dishes[i].$4 == (filter == 1))
                SizedBox(
                  width: cardWidth,
                  child: Material(
                    color: Colors.white,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(19),
                      side: BorderSide(
                        color: selectedDish == i
                            ? red
                            : const Color(0xffe7dece),
                        width: selectedDish == i ? 2 : 1,
                      ),
                    ),
                    child: InkWell(
                      onTap: () {
                        setState(() => selectedDish = i);
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (mounted)
                            Scrollable.ensureVisible(
                              selectionKey.currentContext!,
                              duration: const Duration(milliseconds: 420),
                              curve: Curves.easeOut,
                              alignment: .12,
                            );
                        });
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AspectRatio(
                            aspectRatio: 1.2,
                            child: ClipRect(
                              child: i == 0
                                  ? Image.asset(
                                      'assets/dum.png',
                                      fit: BoxFit.cover,
                                    )
                                  : Align(
                                      alignment: [
                                        Alignment.topLeft,
                                        Alignment.topRight,
                                        Alignment.bottomLeft,
                                        Alignment.bottomRight,
                                      ][i - 1],
                                      child: FractionallySizedBox(
                                        alignment: [
                                          Alignment.topLeft,
                                          Alignment.topRight,
                                          Alignment.bottomLeft,
                                          Alignment.bottomRight,
                                        ][i - 1],
                                        widthFactor: 2,
                                        heightFactor: 2,
                                        child: Image.asset(
                                          'assets/menu.png',
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                label(
                                  dishes[i].$4 ? 'VEG' : 'NON-VEG',
                                  10,
                                  spacing: 1,
                                  color: dishes[i].$4
                                      ? const Color(0xff19613d)
                                      : red,
                                  weight: 800,
                                ),
                                gap(6),
                                ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    minHeight: 39,
                                  ),
                                  child: label(
                                    dishes[i].$1,
                                    17,
                                    weight: 800,
                                    spacing: -.45,
                                  ),
                                ),
                                gap(4),
                                ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    minHeight: 48,
                                  ),
                                  child: label(
                                    dishes[i].$2,
                                    13,
                                    color: const Color(0xff65584c),
                                    height: 1.22,
                                    weight: 500,
                                  ),
                                ),
                                gap(8),
                                Row(
                                  children: [
                                    label('₹${dishes[i].$3}', 19, weight: 900),
                                    const Spacer(),
                                    CircleAvatar(
                                      radius: 15,
                                      backgroundColor: selectedDish == i
                                          ? ink
                                          : sun,
                                      child: Icon(
                                        selectedDish == i
                                            ? Icons.check
                                            : Icons.arrow_upward_rounded,
                                        size: 18,
                                        color: selectedDish == i ? paper : ink,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
          ],
        ),
      ],
    );
  }

  bool pickup = false;
  String? email;
  Future<void> auth(bool signup) async {
    final result = await showDialog<String>(
      context: context,
      builder: (_) => Access(signup),
    );
    if (mounted && result != null) setState(() => email = result);
  }

  Widget choice(bool collect) {
    final selected = pickup == collect;
    return Expanded(
      child: Semantics(
        selected: selected,
        button: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => setState(() => pickup = collect),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: selected ? sun : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                width: 2,
                color: selected ? ink : const Color(0xffe4dccb),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      collect
                          ? Icons.shopping_bag_outlined
                          : Icons.delivery_dining,
                      size: 27,
                    ),
                    const Spacer(),
                    Icon(
                      selected ? Icons.check_circle : Icons.circle_outlined,
                      size: 21,
                      color: selected ? ink : Colors.black38,
                    ),
                  ],
                ),
                gap(10),
                label(collect ? 'Takeaway' : 'Delivery', 17, weight: 800),
                gap(5),
                label(
                  collect ? 'Ready in 15 min' : 'Arrives in 30 min',
                  13,
                  weight: 500,
                ),
                gap(12),
                label('₹${price + (collect ? 0 : 40)}', 24, weight: 900),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1180),
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 32),
            child: LayoutBuilder(
              builder: (context, c) {
                final w = c.maxWidth, wide = w >= 810;
                final d = wide ? w * .48 : w * .72;
                final food = SizedBox(
                  width: wide ? w * .47 : w,
                  height: d * .94,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        top: 0,
                        left: wide ? 0 : (w - d) / 2,
                        child: Container(
                          width: d,
                          height: d,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x581c1000),
                                offset: Offset(7, 10),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/dum.png',
                              fit: BoxFit.cover,
                              scale: 1,
                              excludeFromSemantics: true,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: wide ? 30 : 12,
                        bottom: wide ? 34 : 16,
                        child: Transform.rotate(
                          angle: -.09,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color: paper,
                              border: Border.all(width: 2),
                              borderRadius: BorderRadius.circular(9),
                              boxShadow: const [
                                BoxShadow(offset: Offset(3, 3), color: ink),
                              ],
                            ),
                            child: label(
                              'Chicken Dum  •  ₹249',
                              wide ? 20 : 14,
                              weight: 800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
                final size = wide ? w * .077 : (w * .145).clamp(36.0, 74.0);
                final heading = Padding(
                  padding: EdgeInsets.fromLTRB(
                    wide ? 44 : 22,
                    wide ? 40 : 23,
                    0,
                    wide ? 40 : 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 17),
                          gap(4),
                          label(
                            'KORAMANGALA  /  BLR',
                            12,
                            spacing: 1.3,
                            weight: 800,
                          ),
                        ],
                      ),
                      gap(wide ? 30 : 14),
                      label(
                        'Biryani,',
                        size,
                        weight: 900,
                        spacing: -size * .065,
                        height: .99,
                      ),
                      label(
                        'your way.',
                        size,
                        weight: 900,
                        color: red,
                        spacing: -size * .065,
                        height: 1,
                      ),
                      gap(wide ? 24 : 12),
                      label(
                        'Slow-cooked in small batches.\nDelivered hot or packed to go.',
                        wide ? 20 : 15,
                        weight: 500,
                        height: 1.35,
                      ),
                    ],
                  ),
                );
                final options = Column(
                  key: selectionKey,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    label(
                      'How are you eating?',
                      wide ? 31 : 24,
                      weight: 900,
                      spacing: -1,
                    ),
                    gap(15),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [choice(false), gap(12), choice(true)],
                    ),
                  ],
                );
                final summary = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    label(dishes[selectedDish].$1, 20, weight: 800),
                    gap(6),
                    label(dishes[selectedDish].$2, 14, weight: 500),
                    gap(14),
                    label(
                      pickup
                          ? 'Collect at 5th Block  •  Save ₹40'
                          : '₹$price meal + ₹40 delivery',
                      15,
                      color: red,
                    ),
                    gap(14),
                    if (email == null)
                      pill(
                        pickup
                            ? 'Sign up for takeaway'
                            : 'Sign up for delivery',
                        () => auth(true),
                        arrow: true,
                      )
                    else ...[
                      label('Signed in as $email', 15),
                      gap(6),
                      label(
                        'Your preference is set for this visit. Ordering opens soon.',
                        14,
                        weight: 500,
                      ),
                    ],
                  ],
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.local_fire_department_rounded,
                          color: red,
                          size: 32,
                        ),
                        gap(4),
                        label(
                          'Emberlane',
                          w < 310
                              ? 18
                              : w < 355
                              ? 23
                              : 28,
                          color: red,
                          weight: 900,
                          spacing: -1.6,
                        ),
                        const Spacer(),
                        if (email == null) ...[
                          TextButton(
                            onPressed: () => auth(false),
                            child: label('Log in', 14),
                          ),
                          pill('Sign up', () => auth(true)),
                        ] else
                          pill('Log out', () => setState(() => email = null)),
                      ],
                    ),
                    gap(15),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: ColoredBox(
                        color: sun,
                        child: wide
                            ? Row(
                                children: [
                                  Expanded(child: heading),
                                  food,
                                ],
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [heading, food],
                              ),
                      ),
                    ),
                    gap(wide ? 30 : 22),
                    if (wide)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(flex: 3, child: options),
                          gap(48),
                          Expanded(flex: 2, child: summary),
                        ],
                      )
                    else ...[
                      options,
                      gap(20),
                      summary,
                    ],
                    menu(w),
                    gap(22),
                    Center(
                      child: label(
                        'Launch preview  •  Sample prices and times',
                        12,
                        weight: 500,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    ),
  );
}

class Access extends StatefulWidget {
  final bool signup;
  const Access(this.signup, {super.key});
  @override
  State<Access> createState() => _AccessState();
}

class _AccessState extends State<Access> {
  late bool signup = widget.signup;
  bool busy = false, hide = true;
  final form = GlobalKey<FormState>();
  final email = TextEditingController(), password = TextEditingController();
  String? error;
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (busy || !form.currentState!.validate()) return;
    final address = email.text.trim();
    if (key.isEmpty) {
      Navigator.pop(context, 'demo@emberlane.example');
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final response = await http
          .post(
            Uri.https(
              'identitytoolkit.googleapis.com',
              '/v1/accounts:${signup ? 'signUp' : 'signInWithPassword'}',
              {'key': key},
            ),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'email': address,
              'password': password.text,
              'returnSecureToken': true,
            }),
          )
          .timeout(const Duration(seconds: 15));
      if (!mounted) return;
      if (response.statusCode == 200 &&
          jsonDecode(response.body)['idToken'] is String) {
        Navigator.pop(context, address);
        return;
      }
      error = signup
          ? 'Could not create an account. Try logging in or use another email.'
          : 'Login failed. Check your email and password.';
    } catch (_) {
      error = 'Service unavailable. Please try again.';
    }
    if (mounted) setState(() => busy = false);
  }

  @override
  Widget build(BuildContext context) => Dialog(
    insetPadding: const EdgeInsets.all(16),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 410),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  label('Emberlane', 25, color: red, weight: 900, spacing: -1),
                  const Spacer(),
                  CloseButton(onPressed: () => Navigator.pop(context)),
                ],
              ),
              gap(14),
              label(
                signup ? 'Create account' : 'Welcome back',
                27,
                weight: 900,
              ),
              gap(14),
              if (key.isEmpty) ...[
                label(
                  'Demo only. Use made-up details. No account or password is saved.',
                  14,
                  color: red,
                  weight: 500,
                  height: 1.35,
                ),
                gap(16),
              ],
              TextFormField(
                controller: email,
                enabled: !busy,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (s) =>
                    RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(s!.trim())
                    ? null
                    : 'Enter a valid email',
              ),
              gap(16),
              TextFormField(
                controller: password,
                enabled: !busy,
                obscureText: hide,
                autocorrect: false,
                enableSuggestions: false,
                onFieldSubmitted: (_) => submit(),
                decoration: InputDecoration(
                  labelText: 'Password',
                  suffixIcon: IconButton(
                    tooltip: hide ? 'Show password' : 'Hide password',
                    onPressed: () => setState(() => hide = !hide),
                    icon: Icon(
                      hide
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  ),
                ),
                validator: (s) => s!.isEmpty
                    ? 'Enter your password'
                    : signup && s.length < 8
                    ? 'Use 8 or more characters'
                    : null,
              ),
              gap(18),
              if (error != null) ...[label(error!, 14, color: red), gap(12)],
              pill(
                busy
                    ? 'Please wait…'
                    : signup
                    ? 'Create account'
                    : 'Log in',
                busy ? null : submit,
                arrow: true,
              ),
              TextButton(
                onPressed: busy
                    ? null
                    : () => setState(() {
                        signup = !signup;
                        password.clear();
                        error = null;
                      }),
                child: Text(
                  signup
                      ? 'Already registered? Log in'
                      : 'New to Emberlane? Sign up',
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
