import LeanVerify.Transitions
namespace LeanVerify
def walletWithinDailyCap (w : AgentWalletState) : Prop :=
  w.spentToday <= w.dailyLimit

def escrowConserved (t : TaskEscrowState) (initialEscrow : Nat) : Prop :=
  t.escrowBalance + t.payoutPaid = initialEscrow

def balancesConserved (s : QArbitTokenState) (initialSum : Nat) : Prop :=
  s.senderBalance + s.recipientBalance = initialSum
end LeanVerify
