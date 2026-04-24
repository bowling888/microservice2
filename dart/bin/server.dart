import 'dart:convert';
import 'dart:io';

import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';

void main() async {
  final router = Router()
    ..get('/', (Request request) {
      final payload = {
        'service': 'dart',
        'status': 'ok',
        'config': {
          'database_url': Platform.environment['DATABASE_URI'] ?? '',
          'redis_endpoint': Platform.environment['REDIS_ENDPOINT'] ?? '',
        }
      };
      return Response.ok(
        jsonEncode(payload),
        headers: {'content-type': 'application/json'},
      );
    });

  final port = int.parse(Platform.environment['PORT'] ?? '8080');
  final handler = const Pipeline().addMiddleware(logRequests()).addHandler(router);
  await io.serve(handler, InternetAddress.anyIPv4, port);
}
