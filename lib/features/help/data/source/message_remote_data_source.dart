import 'package:clot/features/help/data/models/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MessageRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final String? openAIApiKey;
  final Dio dio;

  MessageRemoteDataSource({
    required this.firestore,
    required this.auth,
    required this.dio,
    this.openAIApiKey,
  });

  Future<String> getAIResponse(String userMessage) async {
    const apiKey = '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'; 
    const endpoint = 'https://openrouter.ai/api/v1/chat/completions';

    try {
      final response = await dio.post(
        endpoint,
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
            'HTTP-Referer': 'https://your-ecommerce-app.com',
            'X-Title': 'EcommerceAIHelper',
          },
        ),
        data: {
          "model": "openai/gpt-3.5-turbo",
          "messages": [
            {
              "role": "system",
              "content":
                  "You are a smart and friendly AI shopping assistant. "
                  "Your job is to help users discover products, compare items, "
                  "answer questions about delivery and returns, "
                  "and provide professional recommendations.",
            },
            {"role": "user", "content": userMessage},
          ],
        },
      );

      final jsonData = response.data;

      if (jsonData['choices'] != null &&
          jsonData['choices'].isNotEmpty &&
          jsonData['choices'][0]['message'] != null) {
        return jsonData['choices'][0]['message']['content'];
      } else {
        return "AI javob bera olmadi. Qayta urinib ko'ring.";
      }
    } on DioException catch (e) {
      return "Xatolik yuz berdi: ${e.response?.data ?? e.message}";
    } catch (e) {
      return "Noma'lum xatolik: $e";
    }
  }

  Future<void> saveMessageToFirestore(MessageModel message) async {
    final uid = auth.currentUser?.uid;
    if (uid == null) throw Exception('User not authenticated');

    final col = firestore
        .collection('users')
        .doc(uid)
        .collection('help_messages');
    await col.add(message.toMap());
  }

  Stream<List<MessageModel>> messagesStream() {
    final uid = auth.currentUser?.uid;
    if (uid == null) throw Exception('User not authenticated');
    final col = firestore
        .collection('users')
        .doc(uid)
        .collection('help_messages')
        .orderBy('createdAt', descending: false);

    return col.snapshots().map(
      (snap) => snap.docs.map((d) => MessageModel.fromDoc(d)).toList(),
    );
  }
}
