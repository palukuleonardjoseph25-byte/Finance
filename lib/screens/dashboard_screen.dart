import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <({IconData icon, String title, String subtitle})>[
      (icon: Icons.people_alt_outlined, title: 'Students', subtitle: 'Student records and guardians'),
      (icon: Icons.payments_outlined, title: 'Fees & payments', subtitle: 'Fee schedules, payments and balances'),
      (icon: Icons.receipt_long_outlined, title: 'Receipts', subtitle: 'Payment receipts and history'),
      (icon: Icons.account_balance_wallet_outlined, title: 'Expenses & budgets', subtitle: 'Budget ceilings and approvals'),
      (icon: Icons.assessment_outlined, title: 'Reports', subtitle: 'Daily, monthly and annual reports'),
      (icon: Icons.settings_outlined, title: 'Settings', subtitle: 'School year, currencies and access'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('SAINT THOMAS FINANCE'),
        centerTitle: false,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: Image.asset(
            'assets/images/csst-logo.jpg',
            fit: BoxFit.contain,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/csst-logo.jpg',
                      height: 110,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'COMPLEXE SCOLAIRE SAINT THOMAS',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    const Text('Buhimba–Nyabyunyu • Goma, RDC'),
                    const SizedBox(height: 12),
                    const Text(
                      'AMOUR • BIEN ÊTRE • EXCELLENCE',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Welcome to the school finance workspace.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.12,
              ),
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${item.title} module is planned for the next development step.',
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(item.icon, size: 30),
                          const SizedBox(height: 10),
                          Text(
                            item.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.subtitle,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            const Text(
              'Starter version: no real financial records should be entered yet. '
              'Authentication, database operations and audit trails must be completed and tested first.',
              style: TextStyle(color: Colors.deepOrange),
            ),
          ],
        ),
      ),
    );
  }
}
