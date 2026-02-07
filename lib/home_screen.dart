import 'package:fin_meter/models/transaction_model.dart';
import 'package:fin_meter/models/user_model.dart';
import 'package:fin_meter/services/db_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'add_transaction_screen.dart'; // For Add Transaction navigation
import 'profile_screen.dart'; // For Profile navigation
import 'package:fin_meter/transactions_screen.dart'; // For Transactions navigation

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isDesktop = constraints.maxWidth >= 1000;

        // --- Sidebar Content (Defined once, used twice) ---
        // You can edit the Sidebar menus and logo here!
        Widget sidebarContent = Container(
          color: const Color(0xFF050C16),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Logo
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Row(
                  children: [
                    Icon(
                      Icons.account_balance_wallet,
                      color: const Color(0xFF29EBA9),
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "FinTrack",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Menu Items
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF29EBA9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.dashboard,
                    color: Colors.black,
                    size: 22,
                  ),
                  title: const Text(
                    "Dashboard",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {},
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.swap_horiz,
                    color: Colors.grey,
                    size: 22,
                  ),
                  title: const Text(
                    "Add Transactions",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            AddTransactionScreen(isIncome: false),
                      ),
                    );
                  },
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.pie_chart,
                    color: Colors.grey,
                    size: 22,
                  ),
                  title: const Text(
                    "Transactions",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TransactionsScreen(),
                      ),
                    );
                  },
                ),
              ),

              const Spacer(),

              // User Profile & Logout
              // User Profile & Logout
              Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF131A26),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: const CircleAvatar(
                    radius: 18,
                    backgroundColor: Color(0xFF29EBA9),
                    child: Text(
                      "P",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: const Text(
                    "Profile",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text(
                    "Add details",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 10,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  onTap: () {
                    // Close the drawer if we are on mobile
                    if (!isDesktop) {
                      Navigator.pop(context);
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfileScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );

        return Scaffold(
          backgroundColor: const Color(0xFF050C16),
          // Only show AppBar on Mobile/Tablet
          appBar: isDesktop
              ? null
              : AppBar(
                  backgroundColor: const Color(0xFF050C16),
                  elevation: 0,
                  leading: Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                  title: const Text(
                    "FinTrack",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  centerTitle: true,
                  actions: [
                    Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ProfileScreen(),
                            ),
                          );
                        },
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor: const Color(0xFF131A26),
                          child: const Text(
                            "G",
                            style: TextStyle(
                              color: Color(0xFF29EBA9),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
          // Drawer for Mobile/Tablet (Uses sidebarContent)
          drawer: isDesktop
              ? null
              : Drawer(
                  backgroundColor: const Color(0xFF050C16),
                  child: sidebarContent,
                ),
          body: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sidebar for Desktop (Uses sidebarContent)
              if (isDesktop) SizedBox(width: 250, child: sidebarContent),

              Expanded(
                child: StreamBuilder<List<TransactionModel>>(
                  stream: FirebaseAuth.instance.currentUser != null
                      ? DbService().transactionStream(
                          FirebaseAuth.instance.currentUser!.uid,
                        )
                      : const Stream.empty(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF29EBA9),
                        ),
                      );
                    }

                    final transactions = snapshot.data ?? [];
                    final totalIncome = transactions
                        .where((t) => t.isIncome)
                        .fold(0.0, (sum, t) => sum + t.amount);
                    final totalExpense = transactions
                        .where((t) => !t.isIncome)
                        .fold(0.0, (sum, t) => sum + t.amount);
                    final balance = totalIncome - totalExpense;

                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!isDesktop) const SizedBox(height: 10),

                          // Header (Inlined)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // Welcome Text
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Dynamic Greeting
                                      FutureBuilder<UserModel?>(
                                        future: DbService().getUser(
                                          FirebaseAuth
                                              .instance
                                              .currentUser!
                                              .uid,
                                        ),
                                        builder: (context, userSnapshot) {
                                          String name = "User";
                                          if (userSnapshot.hasData &&
                                              userSnapshot.data != null) {
                                            name =
                                                userSnapshot.data!.displayName;
                                          }
                                          return Text(
                                            "Welcome back, $name",
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 8),
                                      const Text(
                                        "Here's your financial overview",
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),

                                  // Desktop Action Buttons
                                  if (isDesktop)
                                    Row(
                                      children: [
                                        ElevatedButton.icon(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    AddTransactionScreen(
                                                      isIncome: true,
                                                    ),
                                              ),
                                            );
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(
                                              0xFF29EBA9,
                                            ),
                                            foregroundColor: Colors.black,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 24,
                                              vertical: 16,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                          icon: const Icon(Icons.add, size: 18),
                                          label: const Text(
                                            "Add Income",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        ElevatedButton.icon(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    AddTransactionScreen(
                                                      isIncome: false,
                                                    ),
                                              ),
                                            );
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(
                                              0xFFFF5252,
                                            ),
                                            foregroundColor: Colors.white,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 24,
                                              vertical: 16,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                          icon: const Icon(Icons.add, size: 18),
                                          label: const Text(
                                            "Add Expense",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),

                              // Mobile Buttons Row
                              if (!isDesktop) ...[
                                const SizedBox(height: 20),
                                Row(
                                  children: [
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  AddTransactionScreen(
                                                    isIncome: true,
                                                  ),
                                            ),
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(
                                            0xFF29EBA9,
                                          ),
                                          foregroundColor: Colors.black,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 24,
                                            vertical: 16,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                        icon: const Icon(Icons.add, size: 18),
                                        label: const Text(
                                          "Add Income",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  AddTransactionScreen(
                                                    isIncome: false,
                                                  ),
                                            ),
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(
                                            0xFFFF5252,
                                          ),
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 24,
                                            vertical: 16,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                        icon: const Icon(Icons.add, size: 18),
                                        label: const Text(
                                          "Add Expense",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),

                          const SizedBox(height: 30),

                          // Stats Grid
                          Wrap(
                            spacing: 20,
                            runSpacing: 20,
                            children: [
                              // Total Income
                              Container(
                                width: (constraints.maxWidth < 600)
                                    ? constraints.maxWidth
                                    : (isDesktop
                                          ? (constraints.maxWidth -
                                                    250 -
                                                    48 -
                                                    60) /
                                                4
                                          : (constraints.maxWidth - 48 - 20) /
                                                2),
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF131A26),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.grey.withValues(alpha: 0.1),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          "Total Income",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: const Color(
                                              0xFF29EBA9,
                                            ).withValues(alpha: 0.2),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.timeline,
                                            color: Color(0xFF29EBA9),
                                            size: 20,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      "₹${totalIncome.toStringAsFixed(2)}",
                                      style: const TextStyle(
                                        color: Color(0xFF29EBA9),
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Total Expenses
                              Container(
                                width: (constraints.maxWidth < 600)
                                    ? constraints.maxWidth
                                    : (isDesktop
                                          ? (constraints.maxWidth -
                                                    250 -
                                                    48 -
                                                    60) /
                                                4
                                          : (constraints.maxWidth - 48 - 20) /
                                                2),
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF131A26),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.grey.withValues(alpha: 0.1),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          "Total Expenses",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: const Color(
                                              0xFFFF5252,
                                            ).withValues(alpha: 0.2),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.trending_down,
                                            color: Color(0xFFFF5252),
                                            size: 20,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      "₹${totalExpense.toStringAsFixed(2)}",
                                      style: const TextStyle(
                                        color: Color(0xFFFF5252),
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Current Balance
                              Container(
                                width: (constraints.maxWidth < 600)
                                    ? constraints.maxWidth
                                    : (isDesktop
                                          ? (constraints.maxWidth -
                                                    250 -
                                                    48 -
                                                    60) /
                                                4
                                          : (constraints.maxWidth - 48 - 20) /
                                                2),
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF131A26),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.grey.withValues(alpha: 0.1),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          "Current Balance",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: Colors.blueAccent.withValues(
                                              alpha: 0.2,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.account_balance_wallet,
                                            color: Colors.blueAccent,
                                            size: 20,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      "₹${balance.toStringAsFixed(2)}",
                                      style: const TextStyle(
                                        color: Colors.blueAccent,
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                  ],
                                ),
                              ),

                              // Transactions Count
                              Container(
                                width: (constraints.maxWidth < 600)
                                    ? constraints.maxWidth
                                    : (isDesktop
                                          ? (constraints.maxWidth -
                                                    250 -
                                                    48 -
                                                    60) /
                                                4
                                          : (constraints.maxWidth - 48 - 20) /
                                                2),
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF131A26),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.grey.withValues(alpha: 0.1),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          "Transactions",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: Colors.orangeAccent
                                                .withValues(alpha: 0.2),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.list_alt,
                                            color: Colors.orangeAccent,
                                            size: 20,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      "${transactions.length}",
                                      style: const TextStyle(
                                        color: Colors.orangeAccent,
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 40),

                          // Recent Transactions
                          const Text(
                            "Recent Transactions",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Transactions List
                          if (transactions.isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(20),
                              child: Center(
                                child: Text(
                                  "No transactions yet. Add one!",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                            )
                          else
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF131A26),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.grey.withValues(alpha: 0.1),
                                ),
                              ),
                              padding: const EdgeInsets.all(16),
                              child: ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: transactions.length,
                                separatorBuilder: (context, index) =>
                                    const Divider(color: Colors.white10),
                                itemBuilder: (context, index) {
                                  final txn = transactions[index];
                                  return Dismissible(
                                    key: Key(txn.id),
                                    direction: DismissDirection.endToStart,
                                    background: Container(
                                      alignment: Alignment.centerRight,
                                      padding: const EdgeInsets.only(right: 20),
                                      color: Colors.red,
                                      child: const Icon(
                                        Icons.delete,
                                        color: Colors.white,
                                      ),
                                    ),
                                    onDismissed: (direction) {
                                      DbService().deleteTransaction(
                                        FirebaseAuth.instance.currentUser!.uid,
                                        txn.id,
                                      );
                                    },
                                    child: ListTile(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                AddTransactionScreen(
                                                  isIncome: txn.isIncome,
                                                  transactionToEdit: txn,
                                                ),
                                          ),
                                        );
                                      },
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                      leading: Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF050C16),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Icon(
                                          txn.isIncome
                                              ? Icons.arrow_downward
                                              : Icons.arrow_upward,
                                          color: txn.isIncome
                                              ? const Color(0xFF29EBA9)
                                              : const Color(0xFFFF5252),
                                        ),
                                      ),
                                      title: Text(
                                        txn.category.isNotEmpty
                                            ? txn.category
                                            : "Unknown",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      subtitle: Text(
                                        "${txn.description} • ${txn.date.day}/${txn.date.month}/${txn.date.year}",
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 12,
                                        ),
                                      ),
                                      trailing: Text(
                                        "${txn.isIncome ? '+' : '-'} ₹${txn.amount.toStringAsFixed(2)}",
                                        style: TextStyle(
                                          color: txn.isIncome
                                              ? const Color(0xFF29EBA9)
                                              : Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
