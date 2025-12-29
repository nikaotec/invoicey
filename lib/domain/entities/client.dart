class Client {
  final String id;
  final String name;
  final String? email;
  final String? phone;
  final String? address;
  final String? taxId;

  Client({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.address,
    this.taxId,
  });

  Client copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? address,
    String? taxId,
  }) {
    return Client(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      taxId: taxId ?? this.taxId,
    );
  }
}
