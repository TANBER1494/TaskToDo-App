import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sqflite/sqflite.dart';

import '../models/task_model.dart';
import '../models/list_model.dart';
import 'database_service.dart';

class SyncService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final DatabaseService _db = DatabaseService.instance;

  // ===========================
  // دالة المزامنة الرئيسية
  // ===========================
  Future<void> syncData() async {
    final user = _auth.currentUser;
    if (user == null) return; // لا نقوم بالمزامنة إذا لم يسجل الدخول

    // التحقق من حالة الإنترنت (يدعم الإصدارات الحديثة من connectivity_plus)
    final List<ConnectivityResult> connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.contains(ConnectivityResult.none)) {
      return; // توقف هنا إذا لم يكن هناك إنترنت
    }

    try {
      await _pushLocalTasks(user.uid);
      await _pullRemoteTasks(user.uid);
      
      // يمكنك إضافة دوال مشابهة للقوائم (Lists) هنا إذا أردت رفعها هي الأخرى
    } catch (e) {
      // في بيئة العمل الحقيقية يفضل تسجيل الأخطاء، لكننا سنكتفي بطباعتها هنا للتجربة
      print("Sync Error: $e");
    }
  }

  // ===========================
  // 1. رفع المهام المحلية غير المتزامنة
  // ===========================
  Future<void> _pushLocalTasks(String userId) async {
    final db = await _db.database;

    // جلب المهام غير المتزامنة والخاصة بهذا المستخدم فقط
    final List<Map<String, dynamic>> unsyncedTasks = await db.query(
      'tasks',
      where: 'isSynced = ? AND userId = ?',
      whereArgs: [0, userId],
    );

    for (var map in unsyncedTasks) {
      final task = Task.fromMap(map);
      
      // إعداد البيانات للرفع (تحويل isSynced إلى 1 في السحابة)
      final taskData = task.toMap();
      taskData['isSynced'] = 1;

      // الرفع إلى فايربيز (كل مستخدم له مجموعة Tasks خاصة به)
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('tasks')
          .doc(task.id)
          .set(taskData);

      // تحديث حالة المهمة محلياً لتصبح متزامنة
      await db.update(
        'tasks',
        {'isSynced': 1},
        where: 'id = ?',
        whereArgs: [task.id],
      );
    }
  }

  // ===========================
  // 2. جلب المهام من السحابة (لضمان تطابق البيانات)
  // ===========================
  Future<void> _pullRemoteTasks(String userId) async {
    final snapshot = await _firestore
        .collection('users')
        .doc(userId)
        .collection('tasks')
        .get();

    if (snapshot.docs.isEmpty) return;

    final db = await _db.database;
    final batch = db.batch();

    for (var doc in snapshot.docs) {
      final taskMap = doc.data();
      taskMap['isSynced'] = 1; // البيانات القادمة من السحابة تعتبر متزامنة

      // Insert أو Replace لضمان عدم تكرار المهام محلياً
      batch.insert(
        'tasks',
        taskMap,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
  }
}