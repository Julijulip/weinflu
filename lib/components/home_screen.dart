import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class SpendingCategory {
  final String name;
  final String subtitle;
  final String amount;
  final double percentChange;
  final String emoji;
  final Color iconBackground;

  const SpendingCategory({
    required this.name,
    required this.subtitle,
    required this.amount,
    required this.percentChange,
    required this.emoji,
    required this.iconBackground,
  });
}

class _HomeScreenState extends State<HomeScreen> {
  // ============================================================
  // COLORES
  // ============================================================

  static const Color primary = Color(0xFF3860FF);
  static const Color blueLight = Color(0xFF6382F5);

  static const Color fieldBackground = Color(0xFFF2F4FC);
  static const Color background = Color(0xFFF7F7F7);

  static const Color textDark = Color(0xFF151515);
  static const Color textGrey = Color(0xFF8E8E8E);

  static const Color success = Color(0xFF24A765);
  static const Color danger = Color(0xFFFF4545);

  // ============================================================
  // TAB SELECCIONADO
  // ============================================================

  int _selectedTab = 0;

  // ============================================================
  // CATEGORÍAS
  // ============================================================

  final List<SpendingCategory> _categories = const [
    SpendingCategory(
      name: 'Food & Drink',
      subtitle: '+ \$ 2250 Today',
      amount: '\$ 391.254,01',
      percentChange: 1.8,
      emoji: '🍕',
      iconBackground: Color(0xFFF1F4FD),
    ),
    SpendingCategory(
      name: 'Electronics',
      subtitle: '+ \$ 2250 Today',
      amount: '\$ 3.176.254,01',
      percentChange: 43.6,
      emoji: '📺',
      iconBackground: Color(0xFFF1F4FD),
    ),
    SpendingCategory(
      name: 'Health',
      subtitle: '+ \$ 110 Today',
      amount: '\$ 38,01',
      percentChange: -25.8,
      emoji: '💊',
      iconBackground: Color(0xFFF1F4FD),
    ),
  ];

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ==================================================
              // HEADER + SECCIÓN AZUL
              // ==================================================
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // SECCIÓN AZUL
                  _buildBlueSection(),

                  // HEADER ENCIMA DEL AZUL
                  Positioned(top: 0, left: 0, right: 0, child: _buildHeader()),
                ],
              ),

              // ==================================================
              // TABS
              // ==================================================
              _buildTabs(),

              // ==================================================
              // CATEGORÍAS
              // ==================================================
              _buildCategoriesSection(),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 93,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,

        // ESQUINAS INFERIORES CURVAS
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(22),
          bottomRight: Radius.circular(22),
        ),
      ),
      child: Row(
        children: [
          // FOTO DE PERFIL
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              color: const Color(0xFFFFD16B),
              image: const DecorationImage(
                image: AssetImage('assets/img/foto.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // STORE NAME
          const Expanded(
            child: Text(
              'Store Name',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: primary,
                fontSize: 22,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          const SizedBox(width: 8),

          // NOTIFICACIONES
          _headerButton(icon: Icons.notifications, notification: true),

          const SizedBox(width: 8),

          // MENÚ
          _headerButton(icon: Icons.more_vert),
        ],
      ),
    );
  }

  // ============================================================
  // BOTONES DEL HEADER
  // ============================================================

  Widget _headerButton({required IconData icon, bool notification = false}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFD9E4FF), width: 1.3),
          ),
          child: Icon(icon, color: primary, size: 20),
        ),

        // PUNTO ROJO
        if (notification)
          Positioned(
            right: 2,
            bottom: 2,
            child: Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: danger,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1),
              ),
            ),
          ),
      ],
    );
  }

  // ============================================================
  // SECCIÓN AZUL
  // ============================================================

  Widget _buildBlueSection() {
    return Container(
      width: double.infinity,

      // ESPACIO DEL HEADER
      padding: const EdgeInsets.fromLTRB(16, 147, 16, 16),

      decoration: const BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // YOUR BUDGET
          const Text(
            'Your budget',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),

          const SizedBox(height: 6),

          // MONTO PRINCIPAL
          _buildMainAmount(),

          const SizedBox(height: 56),

          // INCOMES
          _buildBudgetRow(
            icon: Icons.arrow_upward,
            iconColor: success,
            label: 'Incomes',
            amount: '\$ 700.000,00',
            dateRange: 'From January 1 to January 31',
          ),

          const SizedBox(height: 8),

          // SPENDING
          _buildBudgetRow(
            icon: Icons.arrow_downward,
            iconColor: danger,
            label: 'Spending',
            amount: '\$ 90.000,00',
            dateRange: 'From January 1 to January 31',
          ),
        ],
      ),
    );
  }

  // ============================================================
  // MONTO PRINCIPAL
  // ============================================================

  Widget _buildMainAmount() {
    return SizedBox(
      width: double.infinity,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            // SIGNO $
            const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: Text(
                '\$',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(width: 5),

            // PARTE ENTERA
            const Text(
              '2.868.000',
              style: TextStyle(
                color: Colors.white,
                fontSize: 42,
                fontWeight: FontWeight.w500,
                height: 1,
                letterSpacing: -1,
              ),
            ),

            // DECIMALES
            const Padding(
              padding: EdgeInsets.only(bottom: 2),
              child: Text(
                ',00',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // INCOMES / SPENDING
  // ============================================================

  Widget _buildBudgetRow({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String amount,
    required String dateRange,
  }) {
    return Container(
      width: double.infinity,
      height: 88,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: blueLight,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          // ======================================================
          // ICONO
          // ======================================================
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, color: iconColor, size: 25),
          ),

          const SizedBox(width: 10),

          // ======================================================
          // NOMBRE
          // ======================================================
          Expanded(
            flex: 2,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(width: 5),

          // ======================================================
          // PRECIO + FECHA
          // ======================================================
          Expanded(
            flex: 4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // PRECIO
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Text(
                    amount,
                    maxLines: 1,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const SizedBox(height: 2),

                // FECHA DEBAJO DEL PRECIO
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Text(
                    dateRange,
                    maxLines: 1,
                    style: const TextStyle(color: Colors.white, fontSize: 9),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // ======================================================
          // BOTÓN >
          // ======================================================
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withOpacity(.45),
                width: 1.2,
              ),
            ),
            child: const Icon(
              Icons.chevron_right,
              color: Colors.white,
              size: 23,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // TABS
  // ============================================================

  Widget _buildTabs() {
    return Container(
      width: double.infinity,
      height: 84,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // CATEGORIES
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTab = 0;
                });
              },
              child: Container(
                height: 53,
                decoration: BoxDecoration(
                  color: _selectedTab == 0 ? fieldBackground : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Categories',
                  style: TextStyle(
                    color: textDark,
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),

          // RECENT TRANSACTION
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTab = 1;
                });
              },
              child: Container(
                height: 53,
                decoration: BoxDecoration(
                  color: _selectedTab == 1 ? fieldBackground : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Recent transaction',
                  style: TextStyle(
                    color: _selectedTab == 1 ? textDark : textGrey,
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SECCIÓN DE CATEGORÍAS
  // ============================================================

  Widget _buildCategoriesSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 30, 16, 20),
      color: background,
      child: Column(
        children: [
          // VIEW ALL
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: const [
              Text(
                'View All',
                style: TextStyle(
                  color: primary,
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          // LISTA
          ..._categories.map((category) => _buildCategoryCard(category)),
        ],
      ),
    );
  }

  // ============================================================
  // TARJETA DE CATEGORÍA
  // ============================================================

  Widget _buildCategoryCard(SpendingCategory category) {
    final bool isPositive = category.percentChange >= 0;

    return Container(
      width: double.infinity,
      height: 106,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Row(
        children: [
          // ICONO
          Container(
            width: 53,
            height: 88,
            decoration: BoxDecoration(
              color: category.iconBackground,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(category.emoji, style: const TextStyle(fontSize: 29)),
          ),

          const SizedBox(width: 13),

          // INFORMACIÓN
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // NOMBRE
                Text(
                  category.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 5),

                // SUBTÍTULO
                Text(
                  category.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: textGrey, fontSize: 11),
                ),

                const SizedBox(height: 2),

                // MONTO
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    category.amount,
                    style: const TextStyle(
                      color: primary,
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 4),

          // PORCENTAJE
          Align(
            alignment: Alignment.topRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
              decoration: BoxDecoration(
                color: isPositive
                    ? const Color(0xFFD7F0E3)
                    : const Color(0xFFFFD9D9),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                    color: isPositive ? success : danger,
                    size: 13,
                  ),

                  const SizedBox(width: 2),

                  Text(
                    '${category.percentChange.abs()} %',
                    style: TextStyle(
                      color: isPositive ? success : danger,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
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
