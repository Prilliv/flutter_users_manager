class User {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String? username;
  final String? website;
  final Address? address;
  final Company? company;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.username,
    this.website,
    this.address,
    this.company,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int?,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      username: json['username'] as String?,
      website: json['website'] as String?,
      address: json['address'] != null
          ? Address.fromJson(json['address'] as Map<String, dynamic>)
          : null,
      company: json['company'] != null
          ? Company.fromJson(json['company'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      if (username != null) 'username': username,
      if (website != null) 'website': website,
      if (address != null) 'address': address!.toJson(),
      if (company != null) 'company': company!.toJson(),
    };
  }

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? username,
    String? website,
    Address? address,
    Company? company,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      username: username ?? this.username,
      website: website ?? this.website,
      address: address ?? this.address,
      company: company ?? this.company,
    );
  }
}

class Address {
  final String street;
  final String? suite;
  final String city;
  final String zipcode;
  final Geo? geo;

  Address({
    required this.street,
    this.suite,
    required this.city,
    required this.zipcode,
    this.geo,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      street: json['street'] as String? ?? '',
      suite: json['suite'] as String?,
      city: json['city'] as String? ?? '',
      zipcode: json['zipcode'] as String? ?? '',
      geo: json['geo'] != null
          ? Geo.fromJson(json['geo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'street': street,
      if (suite != null) 'suite': suite,
      'city': city,
      'zipcode': zipcode,
      if (geo != null) 'geo': geo!.toJson(),
    };
  }
}

class Geo {
  final String lat;
  final String lng;

  Geo({required this.lat, required this.lng});

  factory Geo.fromJson(Map<String, dynamic> json) {
    return Geo(
      lat: json['lat'] as String? ?? '0',
      lng: json['lng'] as String? ?? '0',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
    };
  }
}

class Company {
  final String name;
  final String? catchPhrase;
  final String? bs;

  Company({
    required this.name,
    this.catchPhrase,
    this.bs,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      name: json['name'] as String? ?? '',
      catchPhrase: json['catchPhrase'] as String?,
      bs: json['bs'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      if (catchPhrase != null) 'catchPhrase': catchPhrase,
      if (bs != null) 'bs': bs,
    };
  }
}
