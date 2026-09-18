import 'dart:convert';

Verifyotp verifyotpFromJson(String str) =>
    Verifyotp.fromJson(json.decode(str) as Map<String, dynamic>);

String verifyotpToJson(Verifyotp data) => json.encode(data.toJson());

class Verifyotp {
    final String resetTicket;
    final int expiresInSeconds;

    const Verifyotp({
        required this.resetTicket,
        required this.expiresInSeconds,
    });

    factory Verifyotp.fromJson(Map<String, dynamic> json) => Verifyotp(
        resetTicket: json['resetTicket'] as String? ?? '',
        expiresInSeconds: (json['expiresInSeconds'] as num?)?.toInt() ?? 0,
    );

    Map<String, dynamic> toJson() => {
        'resetTicket': resetTicket,
        'expiresInSeconds': expiresInSeconds,
    };
}
