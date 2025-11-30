<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Transaction;
use App\Models\User;

class TransactionController extends Controller
{
    public function createTransaction(Request $request)
    {
        $validatedData = $request->validate([
            'user_id' => 'required|exists:users,id',
            'amount' => 'required|numeric|min:1',
            'transaction_type' => 'required|in:debit,credit',
        ]);

        $transaction = Transaction::create([
            'user_id' => $validatedData['user_id'],
            'amount' => $validatedData['amount'],
            'transaction_type' => $validatedData['transaction_type'],
        ]);

        return response()->json(['message' => 'Transaction created successfully', 'data' => $transaction], 201);
    }

    public function getTransactions($userId)
    {
        $transactions = Transaction::where('user_id', $userId)->get();
        return response()->json(['data' => $transactions]);
    }
}
