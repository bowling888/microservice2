<?php

require __DIR__ . '/vendor/autoload.php';

use Psr\Http\Message\ServerRequestInterface;
use React\EventLoop\Loop;
use React\Http\HttpServer;
use React\Http\Message\Response;
use React\Socket\SocketServer;

$port = getenv('PORT') ?: '8080';

$server = new HttpServer(function (ServerRequestInterface $request) {
    if ($request->getMethod() !== 'GET' || $request->getUri()->getPath() !== '/') {
        return new Response(404, ['Content-Type' => 'application/json'], json_encode(['error' => 'not found']));
    }

    return new Response(
        200,
        ['Content-Type' => 'application/json'],
        json_encode([
            'service' => 'php',
            'status' => 'ok',
            'config' => [
                'database_url' => getenv('DATABASE_URI') ?: '',
                'redis_endpoint' => getenv('REDIS_ENDPOINT') ?: '',
            ]
        ])
    );
});

$socket = new SocketServer("0.0.0.0:$port");
$server->listen($socket);
echo "php service listening on $port\n";
Loop::get()->run();
