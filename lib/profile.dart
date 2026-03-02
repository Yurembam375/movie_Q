import 'package:bookfilim/subsciption.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final Color background = Colors.white; // screen background
  final Color accent = const Color(0xFFF5731C); // orange accent

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(color: Colors.black, fontSize: 20),
        ),
        backgroundColor: background,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: ListView(
            children: [
              const SizedBox(height: 8),

              // Profile Image
              Center(
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.grey[300],
                      child: const Icon(Icons.person,
                          size: 60, color: Colors.black54),
                    ),
                    Positioned(
                      bottom: 4,
                      right: 4,
                      child: Container(
                        decoration: BoxDecoration(
                          color: accent,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(6),
                        child: const Icon(Icons.edit,
                            color: Colors.white, size: 16),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  "Razal Ali",
                  style: TextStyle(fontSize: 20, color: Colors.black87),
                ),
              ),
              const Center(
                child: Text(
                  "Razal@gmail.com",
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ),
              const SizedBox(height: 24),

              // Quick Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildActionCard(Icons.bookmark, "Bookmark"),
                  buildActionCard(Icons.refresh, "History"),
                  buildActionCard(Icons.bar_chart, "Statistics"),
                ],
              ),
              const SizedBox(height: 24),

              // Membership Section
              const Text("Membership",
                  style: TextStyle(color: Colors.black87, fontSize: 18)),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SubscriptionScreen()),
                  );
                },
                child: buildTile(
                  title: "Monthly Subscriptions",
                  subtitle: "Subscription until June 14 2026",
                ),
              ),
              const SizedBox(height: 24),

              // Billing Section
              const Text("Bills & Payment",
                  style: TextStyle(color: Colors.black87, fontSize: 18)),
              const SizedBox(height: 12),
              buildTile(title: "Billing Details", subtitle: ""),

              const Divider(height: 40, color: Colors.black26),

              // Account Section
              const Text("Account & Security",
                  style: TextStyle(color: Colors.black87, fontSize: 18)),
              const SizedBox(height: 12),
              buildTile(
                title: "Your Account",
                subtitle: "Account settings, change number",
              ),

              const SizedBox(height: 16),

              // Legal
              const Text("Legal",
                  style: TextStyle(color: Colors.black87, fontSize: 18)),
              const SizedBox(height: 12),
              buildClickableTile(
                title: "Terms & Conditions",
                subtitle: "Tap to view full policy",
                onTap: () => showPolicyModal(context),
              ),
              const SizedBox(height: 17),
              buildClickableTile(
                title: "Monetization & Payment Policy",
                subtitle: "Tap to view subscriptions, payments & retries",
                onTap: () => showMonetizationPolicyModal(context),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  'crave studios opc pvt Ltd',
                  style: TextStyle(
                    color: Colors.black38,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===== UI helpers =====

  Widget buildActionCard(IconData icon, String label) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.shade100),
      ),
      child: Column(
        children: [
          Icon(icon, size: 28, color: accent),
          const SizedBox(height: 8),
          Text(label,
              style: const TextStyle(color: Colors.black87, fontSize: 13)),
        ],
      ),
    );
  }

  Widget buildTile({required String title, required String subtitle}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.shade100),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                        const TextStyle(color: Colors.black87, fontSize: 15)),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: const TextStyle(
                          color: Colors.black54, fontSize: 13)),
                ]
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: accent, size: 16),
        ],
      ),
    );
  }

  Widget buildClickableTile({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: buildTile(title: title, subtitle: subtitle),
    );
  }

  // ===== POPUP SHEET: Terms & Conditions =====
  void showPolicyModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text("Terms & Conditions",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const Divider(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildPolicySection("Subscriptions & Billing", [
                        "Subscriptions are personal and auto-renew at the end of each billing cycle unless cancelled at least 24 hours before renewal.",
                        "Billing currency is INR. Applicable taxes (e.g., GST) may be added to the displayed price.",
                        "Cancel anytime from Your Account; access continues until the end of the paid period.",
                        "We may change prices or plans with prior notice; changes apply on your next billing cycle."
                      ]),
                      buildPolicySection("Coins & In-App Purchases", [
                        "Coins are a virtual good used to unlock or rent content/features inside the app.",
                        "Coins have no monetary value outside the app, are non-transferable, and cannot be redeemed for cash.",
                        "Promotional or bonus coins may have expiry dates and usage limits stated at the time of offer."
                      ]),
                      buildPolicySection("Refund & Fund Policies", [
                        "We do not provide refunds for consumed coins, already-streamed/rented titles, or partially used subscription periods.",
                        "Refunds are considered only in limited cases: duplicate charges, accidental double purchase of the same item, failed playback or unavailable content within 24 hours of purchase, or unauthorized transactions (with supporting evidence).",
                        "How to request: contact support with your transaction ID within 48 hours of charge.",
                        "Resolution timeline: we typically process outcomes within 7 working days; approved refunds are returned to the original payment method within 5–7 business days.",
                        "If a payment succeeds but content is not delivered/accessible due to our systems, we will either restore access or issue a refund/coin reversal.",
                        "Where required by law, pro-rata refunds may be issued at our discretion."
                      ]),
                      const SizedBox(height: 12),
                      const Text(
                        "Last updated: 13 Aug 2025 @Softway It solution hub",
                        style:
                            TextStyle(color: Colors.black38, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ===== POPUP SHEET: Monetization & Payment Policy =====
  void showMonetizationPolicyModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text("Monetization & Payment Policy",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const Divider(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildPolicySection("Subscription & Billing Policy", [
                        "Our platform offers multiple subscription tiers, including monthly and annual plans, pay-per-view for select titles, and ad-supported free tier (if available).",
                        "Full details including pricing, features, and validity are available on the Subscription page and may change from time to time."
                      ]),
                      buildPolicySection("Billing Cycle", [
                        "Subscriptions are billed in advance on a recurring basis (monthly, annually) depending on the chosen plan.",
                        "Your billing date is based on the day you purchase your subscription."
                      ]),
                      buildPolicySection("Auto-Renewal Terms", [
                        "Subscriptions automatically renew unless cancelled at least 24 hours before the renewal date.",
                        "Renewal will be charged at the then-current subscription price.",
                        "Auto-renewal can be turned off via your account settings or your payment provider’s subscription management tool."
                      ]),
                      buildPolicySection("Payment Methods", [
                        "We accept UPI, Debit/Credit Cards, Net Banking, Mobile Wallets, and International Gateways where available.",
                        "All payments are processed securely through certified payment gateways compliant with PCI-DSS standards."
                      ]),
                      buildPolicySection("Failed Payment Handling", [
                        "If your payment fails, you will receive three retry attempts within 7 days.",
                        "Access to premium content may be suspended until successful payment.",
                        "After repeated failures, your subscription may be cancelled and require reactivation."
                      ]),
                      const SizedBox(height: 12),
                      const Text(
                        "Last updated: 13 Aug 2025 @Softway It solution hub",
                        style:
                            TextStyle(color: Colors.black38, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ===== Policy helpers =====
  Widget buildPolicySection(String title, List<String> bullets) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          ...bullets.map((b) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("•  "),
                    Expanded(child: Text(b)),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
