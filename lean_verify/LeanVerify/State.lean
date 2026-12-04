import LeanVerify.Types
namespace LeanVerify
structure AgentWalletState where
  isEmergencyLocked : Bool
  singleTxLimit : Nat
  dailyLimit : Nat
  spentToday : Nat
  lastResetDay : Nat
  deriving Repr, DecidableEq

structure TaskEscrowState where
  escrowBalance : Nat
  payoutPaid : Nat
  status : TaskStatus
  rewardAmount : Nat
  deriving Repr, DecidableEq

structure QArbitTokenState where
  totalSupply : Nat
  senderBalance : Nat
  recipientBalance : Nat
  deriving Repr, DecidableEq
end LeanVerify
