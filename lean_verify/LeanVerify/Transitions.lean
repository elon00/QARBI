import LeanVerify.State
namespace LeanVerify
def executeWalletTx (w : AgentWalletState) (whitelisted : Bool) (value currentDay : Nat) :
    Option AgentWalletState :=
  if w.isEmergencyLocked then none
  else if !whitelisted then none
  else if value > w.singleTxLimit then none
  else
    let baseSpent := if currentDay > w.lastResetDay then 0 else w.spentToday
    if baseSpent + value > w.dailyLimit then none
    else some { w with spentToday := baseSpent + value, lastResetDay := max w.lastResetDay currentDay }

def settleTaskEscrow (t : TaskEscrowState) : Option TaskEscrowState :=
  match t.status with
  | TaskStatus.inProgress =>
      if t.escrowBalance >= t.rewardAmount then
        some { t with escrowBalance := t.escrowBalance - t.rewardAmount,
                      payoutPaid := t.payoutPaid + t.rewardAmount,
                      status := TaskStatus.completed }
      else none
  | _ => none

def transferQarbi (s : QArbitTokenState) (amount : Nat) : Option QArbitTokenState :=
  if s.senderBalance >= amount then
    some { s with senderBalance := s.senderBalance - amount,
                  recipientBalance := s.recipientBalance + amount }
  else none
end LeanVerify
