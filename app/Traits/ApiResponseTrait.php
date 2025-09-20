<?php

namespace App\Traits;

trait ApiResponseTrait
{


    public function SuccessResponse($message, $data = [], $code = 200)
    {
        return response()->json([
            'data' => $data,
            'message' => $message,

        ], $code);
    }

    public function ErrorResponse($message, $code = 403)
    {
        return response()->json([
            'message' => $message,
        ], $code);
    }
}
