import 'package:fin_meter/add_transaction_screen.dart';
import 'package:fin_meter/models/transaction_model.dart';
import 'package:fin_meter/services/db_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final DbService _dbService = DbService();
  final String _uid = FirebaseAuth.instance.currentUser!.uid;

  // Filter States
  String? _selectedCategory;
  bool? _isIncomeFilter; // null = all, true = income, false = expense
  DateTimeRange? _selectedDateRange;

  // Pagination (For future implementation, currently client-side filtering)
  // int _limit = 10;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Filter Logic
  bool _filterTransaction(TransactionModel txn) {
    // 1. Search Query
    if (_searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      final description = txn.description.toLowerCase();
      final category = txn.category.toLowerCase();
      if (!description.contains(query) && !category.contains(query)) {
        return false;
      }
    }

    // 2. Category
    if (_selectedCategory != null && txn.category != _selectedCategory) {
      return false;
    }

    // 3. Type (Income/Expense)
    if (_isIncomeFilter != null && txn.isIncome != _isIncomeFilter) {
      return false;
    }

    // 4. Date Range
    if (_selectedDateRange != null) {
      if (txn.date.isBefore(_selectedDateRange!.start) ||
          txn.date.isAfter(
            _selectedDateRange!.end.add(const Duration(days: 1)),
          )) {
        return false;
      }
    }

    return true;
  }

  // Delete Confirmation Modal
  Future<void> _confirmDelete(String transactionId) async {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF131A26),
          title: const Text(
            "Delete Transaction",
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            "Are you sure you want to delete this transaction?",
            style: TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () async {
                await _dbService.deleteTransaction(_uid, transactionId);
                if (context.mounted) Navigator.pop(context);
              },
              child: const Text(
                "Delete",
                style: TextStyle(color: Color(0xFFFF5252)),
              ),
            ),
          ],
        );
      },
    );
  }

  // Date Range Picker
  Future<void> _pickDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            scaffoldBackgroundColor: const Color(
              0xFF050C16,
            ), // Dark background for fullscreen
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF29EBA9), // Header background / selected dates
              onPrimary: Colors.black, // Header text / selected text
              surface: Color(0xFF131A26), // Calendar background
              onSurface: Colors.white, // Calendar text
            ),
            dialogBackgroundColor: const Color(0xFF131A26),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF050C16),
              iconTheme: IconThemeData(color: Colors.white),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDateRange = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050C16),
      appBar: AppBar(
        title: const Text(
          "All Transactions",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF050C16),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(
              Icons.filter_list,
              color:
                  (_selectedCategory != null ||
                      _isIncomeFilter != null ||
                      _selectedDateRange != null)
                  ? const Color(0xFF29EBA9)
                  : Colors.white,
            ),
            onPressed: () {
              // Reset Filters
              setState(() {
                _selectedCategory = null;
                _isIncomeFilter = null;
                _selectedDateRange = null;
                _searchController.clear();
              });
            },
            tooltip: "Clear Filters",
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter & Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Search Field
                TextField(
                  controller: _searchController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Search transactions...",
                    hintStyle: const TextStyle(color: Colors.grey),
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    filled: true,
                    fillColor: const Color(0xFF131A26),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (val) => setState(() {}),
                ),
                const SizedBox(height: 12),

                // Filters Row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      // Date Filter
                      FilterChip(
                        label: Text(
                          _selectedDateRange == null
                              ? "Date Range"
                              : "${_selectedDateRange!.start.day}/${_selectedDateRange!.start.month} - ${_selectedDateRange!.end.day}/${_selectedDateRange!.end.month}",
                        ),
                        selected: _selectedDateRange != null,
                        onSelected: (_) => _pickDateRange(),
                        backgroundColor: const Color(0xFF131A26),
                        labelStyle: TextStyle(
                          color: _selectedDateRange != null
                              ? Colors.black
                              : Colors.white,
                        ),
                        selectedColor: const Color(0xFF29EBA9),
                        checkmarkColor: Colors.black,
                      ),
                      const SizedBox(width: 8),

                      // Income Filter
                      FilterChip(
                        label: const Text("Income"),
                        selected: _isIncomeFilter == true,
                        onSelected: (selected) {
                          setState(() {
                            _isIncomeFilter = selected ? true : null;
                          });
                        },
                        backgroundColor: const Color(0xFF131A26),
                        labelStyle: TextStyle(
                          color: _isIncomeFilter == true
                              ? Colors.black
                              : Colors.white,
                        ),
                        selectedColor: const Color(0xFF29EBA9),
                        checkmarkColor: Colors.black,
                      ),
                      const SizedBox(width: 8),

                      // Expense Filter
                      FilterChip(
                        label: const Text("Expense"),
                        selected: _isIncomeFilter == false,
                        onSelected: (selected) {
                          setState(() {
                            _isIncomeFilter = selected ? false : null;
                          });
                        },
                        backgroundColor: const Color(0xFF131A26),
                        labelStyle: TextStyle(
                          color: _isIncomeFilter == false
                              ? Colors.black
                              : Colors.white,
                        ),
                        selectedColor: const Color(0xFF29EBA9),
                        checkmarkColor: Colors.black,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Transactions List
          Expanded(
            child: StreamBuilder<List<TransactionModel>>(
              stream: _dbService.transactionStream(_uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFF29EBA9)),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text(
                      "No transactions found",
                      style: TextStyle(color: Colors.grey),
                    ),
                  );
                }

                // Apply Filters locally
                final filteredList = snapshot.data!
                    .where(_filterTransaction)
                    .toList(); // Pagination: here we would take(10)

                if (filteredList.isEmpty) {
                  return const Center(
                    child: Text(
                      "No matches for filters",
                      style: TextStyle(color: Colors.grey),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filteredList.length,
                  separatorBuilder: (_, __) =>
                      const Divider(color: Colors.white10),
                  itemBuilder: (context, index) {
                    final txn = filteredList[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddTransactionScreen(
                              isIncome: txn.isIncome,
                              transactionToEdit: txn,
                            ),
                          ),
                        );
                      },
                      leading: CircleAvatar(
                        backgroundColor: txn.isIncome
                            ? const Color(0xFF29EBA9).withValues(alpha: 0.2)
                            : const Color(0xFFFF5252).withValues(alpha: 0.2),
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
                        txn.category,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "${txn.description} • ${txn.date.day}/${txn.date.month}/${txn.date.year}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "₹${txn.amount.toStringAsFixed(2)}",
                            style: TextStyle(
                              color: txn.isIncome
                                  ? const Color(0xFF29EBA9)
                                  : const Color(0xFFFF5252),
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.white,
                              size: 20,
                            ),
                            onPressed: () => _confirmDelete(txn.id),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
