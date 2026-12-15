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
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('COMPLEXE SCOLAIRE SAINT THOMAS',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 6),
                    Text('Buhimba–Nyabyunyu • Goma, RDC'),
                    SizedBox(height: 12),
                    Text('AMOUR • BIEN ÊTRE • EXCELLENCE'),
                    SizedBox(height: 12),
                    Text('Welcome to the school finance workspace.'),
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
                      SnackBar(content: Text('${item.title} module is planned for the next development step.')),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(item.icon, size: 30),
                          const SizedBox(height: 10),
                          Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(item.subtitle, style: Theme.of(context).textTheme.bodySmall),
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
