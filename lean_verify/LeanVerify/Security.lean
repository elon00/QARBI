import LeanVerify.Invariants
namespace LeanVerify
theorem emergency_lock_blocks_execute (w : AgentWalletState) (wl : Bool) (v d : Nat)
    (hLock : w.isEmergencyLocked = true) :
    executeWalletTx w wl v d = none := by
  simp [executeWalletTx, hLock]

theorem non_whitelisted_target_rejected (w : AgentWalletState) (v d : Nat)
    (hLock : w.isEmergencyLocked = false) :
    executeWalletTx w false v d = none := by
  simp [executeWalletTx, hLock]

theorem double_settlement_impossible (t : TaskEscrowState)
    (hDone : t.status = TaskStatus.completed) :
    settleTaskEscrow t = none := by
  simp [settleTaskEscrow, hDone]
end LeanVerify
