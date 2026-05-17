import 'package:flutter/material.dart';
import 'package:aarfin/core/utils/dummy_data.dart';

class AppStateController extends ChangeNotifier {
  // Navigation State
  int _selectedMenuIndex = 0;
  int get selectedMenuIndex => _selectedMenuIndex;

  // Auth State
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  // Mock Database lists
  final List<Member> _members = DummyData.getMembers();
  final List<ChitGroup> _groups = DummyData.getGroups();
  final List<Payment> _payments = DummyData.getPayments();
  final List<Auction> _auctions = DummyData.getAuctions();
  final List<Expense> _expenses = DummyData.getExpenses();

  // Search Filter State
  String _searchMemberQuery = '';
  String get searchMemberQuery => _searchMemberQuery;

  // Agency Profile Settings State
  String _agencyName = 'AarFin Chit Fund Agency';
  String _agencyAddress = '78, Mount Road, Chennai - 600002';
  String _agencyEmail = 'admin@aarfin.com';

  String get agencyName => _agencyName;
  String get agencyAddress => _agencyAddress;
  String get agencyEmail => _agencyEmail;

  // Getters
  List<Member> get members {
    if (_searchMemberQuery.isEmpty) {
      return _members;
    }
    return _members
        .where((m) =>
            m.name.toLowerCase().contains(_searchMemberQuery.toLowerCase()) ||
            m.memberId.toLowerCase().contains(_searchMemberQuery.toLowerCase()) ||
            m.phone.contains(_searchMemberQuery))
        .toList();
  }

  List<ChitGroup> get groups => _groups;
  List<Payment> get payments => _payments;
  List<Auction> get auctions => _auctions;
  List<Expense> get expenses => _expenses;

  // Summary Metrics
  int get totalGroupsCount => _groups.length;
  int get totalMembersCount => _members.length;
  
  double get totalWeeklyCollection {
    return _payments
        .where((p) => p.isPaid)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  double get totalPendingCollection {
    return _payments
        .where((p) => !p.isPaid)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  // Set Navigation
  void setMenuIndex(int index) {
    _selectedMenuIndex = index;
    notifyListeners();
  }

  // Auth Functions
  bool login(String email, String password) {
    if (email.isNotEmpty && password.isNotEmpty) {
      _isLoggedIn = true;
      _selectedMenuIndex = 0; // Go to Dashboard
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _selectedMenuIndex = 0;
    notifyListeners();
  }

  // Search Members
  void searchMembers(String query) {
    _searchMemberQuery = query;
    notifyListeners();
  }

  // Add Member
  void addMember(String name, String phone, String address, String memberId) {
    final newMember = Member(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      phone: phone,
      address: address,
      memberId: memberId,
      qrCodeData: 'AarFin-$memberId-$name',
    );
    _members.insert(0, newMember);
    notifyListeners();
  }

  // Add Group
  void addGroup(String name, double weeklyAmount, int durationWeeks, int memberCount) {
    final newGroup = ChitGroup(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      weeklyAmount: weeklyAmount,
      memberCount: memberCount,
      durationWeeks: durationWeeks,
      startDate: DateTime.now().toString().split(' ')[0],
    );
    _groups.insert(0, newGroup);
    notifyListeners();
  }

  // Toggle Payment Paid Status
  void togglePaymentStatus(String id) {
    final index = _payments.indexWhere((p) => p.id == id);
    if (index != -1) {
      _payments[index].isPaid = !_payments[index].isPaid;
      notifyListeners();
    }
  }

  // Add Auction Winner
  void addAuction(String groupName, int week, String winner, double bidAmt, double comm) {
    final newAuction = Auction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      groupName: groupName,
      weekNumber: week,
      winnerName: winner,
      auctionAmount: bidAmt,
      commission: comm,
    );
    _auctions.insert(0, newAuction);
    notifyListeners();
  }

  // Add Expense
  void addExpense(String title, double amount, String date, String category) {
    final newExpense = Expense(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      amount: amount,
      date: date,
      category: category,
    );
    _expenses.insert(0, newExpense);
    notifyListeners();
  }

  // Update Settings Profile
  void updateAgencyProfile(String name, String address, String email) {
    _agencyName = name;
    _agencyAddress = address;
    _agencyEmail = email;
    notifyListeners();
  }
}
