<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class RestrictIpAddress
{
    public function handle(Request $request, Closure $next): Response
    {
        $allowedIps = config("app.allowed_ips", []);

        if (!in_array($request->ip(), $allowedIps, true)) {
            abort(403, "Unauthorized IP address.");
        }

        return $next($request);
    }
}
