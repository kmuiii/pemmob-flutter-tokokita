class Login {
  int? code;
  bool? status;
  String? token;
  int? userID;
  String? userEmail;

  Login({
    this.code,
    this.status,
    this.token,
    this.userID,
    this.userEmail,
  });

  factory Login.fromJson(Map<String, dynamic> obj) {
    bool hasDataMap = obj['data'] != null && obj['data'] is Map<String, dynamic>;
    Map<String, dynamic>? dataMap = hasDataMap ? obj['data'] : null;
    Map<String, dynamic>? userMap = (dataMap != null && dataMap['user'] is Map<String, dynamic>)
        ? dataMap['user']
        : null;

    return Login(
      code: obj['code'],
      status: obj['status'],
      token: dataMap?['token'],
      userID: userMap?['id'] is int
          ? userMap!['id']
          : int.tryParse(userMap?['id']?.toString() ?? ''),
      userEmail: userMap?['email'],
    );
  }
}
