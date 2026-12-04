import LeanVerify.Security
namespace LeanVerify
theorem execute_preserves_daily_cap (w w' : AgentWalletState) (wl : Bool) (v d : Nat)
    (hExec : executeWalletTx w wl v d = some w') :
    walletWithinDailyCap w' := by
  unfold executeWalletTx at hExec
  split at hExec
  · contradiction
  · split at hExec
    · contradiction
    · split at hExec
      · contradiction
      · dsimp only at hExec
        by_cases hDay : d > w.lastResetDay
        · simp only [hDay, ↓reduceIte] at hExec
          split at hExec
          · contradiction
          · injection hExec with hEq; subst hEq; unfold walletWithinDailyCap; dsimp only; omega
        · simp only [hDay, ↓reduceIte] at hExec
          split at hExec
          · contradiction
          · injection hExec with hEq; subst hEq; unfold walletWithinDailyCap; dsimp only; omega

theorem settle_task_conserves_escrow (t t' : TaskEscrowState) (initEsc : Nat)
    (hCons : escrowConserved t initEsc) (hSettle : settleTaskEscrow t = some t') :
    escrowConserved t' initEsc := by
  unfold settleTaskEscrow at hSettle
  cases hSt : t.status with
  | inProgress =>
      rw [hSt] at hSettle
      dsimp only at hSettle
      split at hSettle
      · injection hSettle with hEq
        subst hEq
        unfold escrowConserved at *
        dsimp only
        omega
      · contradiction
  | openTask => rw [hSt] at hSettle; contradiction
  | completed => rw [hSt] at hSettle; contradiction
  | cancelled => rw [hSt] at hSettle; contradiction

theorem qarbi_transfer_conserves_sum (s s' : QArbitTokenState) (amt initSum : Nat)
    (hCons : balancesConserved s initSum) (hTx : transferQarbi s amt = some s') :
    balancesConserved s' initSum := by
  unfold transferQarbi at hTx
  split at hTx
  · injection hTx with hEq
    subst hEq
    unfold balancesConserved at *
    dsimp only
    omega
  · contradiction
end LeanVerify
