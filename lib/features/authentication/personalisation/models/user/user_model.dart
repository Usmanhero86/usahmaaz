import 'package:json_annotation/json_annotation.dart';
import '../../../../../utils/formatters/formatter.dart';
part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  UserModel({
    required this.id,
    required this.userName,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.profilePicture,
    required this.role,
    required this.createdAt,
  });

  // -- Keep those values final which you do not want to update

  @JsonKey(name: 'id')
  final String id;

  @JsonKey(name: 'userName')
  final String userName;

  @JsonKey(name: 'email')
  final String email;

  @JsonKey(name: 'firstName')
  String firstName;

  @JsonKey(name: 'lastName')
  String lastName;

  @JsonKey(name: 'phoneNumber')
  String phoneNumber;

  @JsonKey(name: 'profilePicture')
  String profilePicture;

  @JsonKey(name: 'role')
  final String role;

  @JsonKey(name: 'createdAt')
  final String createdAt;


  //-- Helper Function to get the full Name
  String get fullName => "$firstName $lastName";

  //---- Helper Function to format phone number
  String get formattedPhoneNo => UFormatter.formatPhoneNumber(phoneNumber);

  // ---Static function to split full Name into first and last name
  static List<String> nameParts(String fullName) => fullName.split(" "); // Fixed: split by space

  //---- static function to generate a username from the full name
  static String generateUsername(String fullName) {
    List<String> nameParts = fullName.split(' '); // Fixed: split by space
    String firstName = nameParts[0].toLowerCase();
    String lastName = nameParts.length > 1 ? nameParts[1].toLowerCase() : "";

    String camelCaseUsername = "$firstName$lastName";
    String usernameWithPrefix = "cwt_$camelCaseUsername";
    return usernameWithPrefix;
  }

  //--- static function to create an empty user model
  static UserModel empty() => UserModel(
    id: '',
    userName: "",
    email: "",
    firstName: '',
    lastName: '',
    phoneNumber: '',
    profilePicture: '',
    role: '',
    createdAt: '',
  );


  // JSON Serialization methods
  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}