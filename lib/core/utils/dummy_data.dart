// Member Model
class Member {
  final String id;
  final String name;
  final String phone;
  final String address;
  final String memberId;
  final String qrCodeData;

  Member({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.memberId,
    required this.qrCodeData,
  });

  Member copyWith({
    String? id,
    String? name,
    String? phone,
    String? address,
    String? memberId,
    String? qrCodeData,
  }) {
    return Member(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      memberId: memberId ?? this.memberId,
      qrCodeData: qrCodeData ?? this.qrCodeData,
    );
  }
}

// Chit Group Model
class ChitGroup {
  final String id;
  final String name;
  final double weeklyAmount;
  final int memberCount;
  final int durationWeeks;
  final String startDate;

  ChitGroup({
    required this.id,
    required this.name,
    required this.weeklyAmount,
    required this.memberCount,
    required this.durationWeeks,
    required this.startDate,
  });
}

// Payment Model
class Payment {
  final String id;
  final String memberName;
  final String memberId;
  final String groupName;
  final int weekNumber;
  final double amount;
  bool isPaid;

  Payment({
    required this.id,
    required this.memberName,
    required this.memberId,
    required this.groupName,
    required this.weekNumber,
    required this.amount,
    required this.isPaid,
  });
}

// Auction Model
class Auction {
  final String id;
  final String groupName;
  final int weekNumber;
  final String winnerName;
  final double auctionAmount;
  final double commission;

  Auction({
    required this.id,
    required this.groupName,
    required this.weekNumber,
    required this.winnerName,
    required this.auctionAmount,
    required this.commission,
  });
}

// Expense Model
class Expense {
  final String id;
  final String title;
  final double amount;
  final String date;
  final String category;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  });
}

// Static Seed Data Provider
class DummyData {
  static List<Member> getMembers() {
    return [
      Member(
        id: '1',
        name: 'Aravindh Raj',
        phone: '+91 98765 43210',
        address: '12, Anna Nagar, Chennai',
        memberId: 'MB-001',
        qrCodeData: 'AarFin-MB001-Aravindh',
      ),
      Member(
        id: '2',
        name: 'Suresh Kumar',
        phone: '+91 94432 18907',
        address: '45B, Gandhipuram, Coimbatore',
        memberId: 'MB-002',
        qrCodeData: 'AarFin-MB002-Suresh',
      ),
      Member(
        id: '3',
        name: 'Meena Subramaniam',
        phone: '+91 81234 56789',
        address: '8/1, West Car Street, Madurai',
        memberId: 'MB-003',
        qrCodeData: 'AarFin-MB003-Meena',
      ),
      Member(
        id: '4',
        name: 'Prakash Rao',
        phone: '+91 70123 98456',
        address: '101, Residency Road, Bangalore',
        memberId: 'MB-004',
        qrCodeData: 'AarFin-MB004-Prakash',
      ),
      Member(
        id: '5',
        name: 'Janani Ramesh',
        phone: '+91 99401 23456',
        address: '56, Beach Road, Pondicherry',
        memberId: 'MB-005',
        qrCodeData: 'AarFin-MB005-Janani',
      ),
      Member(
        id: '6',
        name: 'Vijay Karthik',
        phone: '+91 98402 87654',
        address: '22, Cross Street, Trichy',
        memberId: 'MB-006',
        qrCodeData: 'AarFin-MB006-Vijay',
      ),
    ];
  }

  static List<ChitGroup> getGroups() {
    return [
      ChitGroup(
        id: 'g1',
        name: 'Super Elite Chit (10L)',
        weeklyAmount: 5000,
        memberCount: 50,
        durationWeeks: 50,
        startDate: '2026-04-15',
      ),
      ChitGroup(
        id: 'g2',
        name: 'Smart Invest (5L)',
        weeklyAmount: 2500,
        memberCount: 40,
        durationWeeks: 40,
        startDate: '2026-05-01',
      ),
      ChitGroup(
        id: 'g3',
        name: 'Weekly Gold Saver (2L)',
        weeklyAmount: 1000,
        memberCount: 20,
        durationWeeks: 20,
        startDate: '2026-05-10',
      ),
    ];
  }

  static List<Payment> getPayments() {
    return [
      Payment(
        id: 'p1',
        memberName: 'Aravindh Raj',
        memberId: 'MB-001',
        groupName: 'Super Elite Chit (10L)',
        weekNumber: 4,
        amount: 5000,
        isPaid: true,
      ),
      Payment(
        id: 'p2',
        memberName: 'Suresh Kumar',
        memberId: 'MB-002',
        groupName: 'Super Elite Chit (10L)',
        weekNumber: 4,
        amount: 5000,
        isPaid: false,
      ),
      Payment(
        id: 'p3',
        memberName: 'Meena Subramaniam',
        memberId: 'MB-003',
        groupName: 'Super Elite Chit (10L)',
        weekNumber: 4,
        amount: 5000,
        isPaid: true,
      ),
      Payment(
        id: 'p4',
        memberName: 'Prakash Rao',
        memberId: 'MB-004',
        groupName: 'Smart Invest (5L)',
        weekNumber: 2,
        amount: 2500,
        isPaid: true,
      ),
      Payment(
        id: 'p5',
        memberName: 'Janani Ramesh',
        memberId: 'MB-005',
        groupName: 'Smart Invest (5L)',
        weekNumber: 2,
        amount: 2500,
        isPaid: false,
      ),
      Payment(
        id: 'p6',
        memberName: 'Vijay Karthik',
        memberId: 'MB-006',
        groupName: 'Weekly Gold Saver (2L)',
        weekNumber: 1,
        amount: 1000,
        isPaid: false,
      ),
    ];
  }

  static List<Auction> getAuctions() {
    return [
      Auction(
        id: 'a1',
        groupName: 'Super Elite Chit (10L)',
        weekNumber: 1,
        winnerName: 'Aravindh Raj',
        auctionAmount: 220000,
        commission: 25000,
      ),
      Auction(
        id: 'a2',
        groupName: 'Super Elite Chit (10L)',
        weekNumber: 2,
        winnerName: 'Meena Subramaniam',
        auctionAmount: 215000,
        commission: 25000,
      ),
      Auction(
        id: 'a3',
        groupName: 'Smart Invest (5L)',
        weekNumber: 1,
        winnerName: 'Prakash Rao',
        auctionAmount: 110000,
        commission: 12500,
      ),
    ];
  }

  static List<Expense> getExpenses() {
    return [
      Expense(
        id: 'e1',
        title: 'Office Internet & Utilities',
        amount: 3500,
        date: '2026-05-02',
        category: 'Utilities',
      ),
      Expense(
        id: 'e2',
        title: 'Software Licensing & Cloud Storage',
        amount: 8200,
        date: '2026-05-05',
        category: 'IT / SaaS',
      ),
      Expense(
        id: 'e3',
        title: 'Marketing Pamphlets & Banners',
        amount: 4500,
        date: '2026-05-12',
        category: 'Marketing',
      ),
      Expense(
        id: 'e4',
        title: 'Tea & Office Snacks',
        amount: 1200,
        date: '2026-05-15',
        category: 'Office Pantry',
      ),
    ];
  }
}
