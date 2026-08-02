import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';

class SupabaseService {
  final supabase = Supabase.instance.client;

  Future<void> insertUser(UserModel user) async {
    await supabase.from('users').insert(user.toJson());
  }

  Future<List<UserModel>> getUsers() async {
    final data = await supabase
        .from('users')
        .select()
        .not('name', 'is', null)
        .not('email', 'is', null);

    return data.map<UserModel>((json) => UserModel.fromJson(json)).toList();
  }
}
