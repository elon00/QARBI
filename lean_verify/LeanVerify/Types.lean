namespace LeanVerify
inductive AgentStatus where
  | active | dormant | terminated
  deriving Repr, DecidableEq

inductive TaskStatus where
  | openTask | inProgress | completed | cancelled
  deriving Repr, DecidableEq

def maxReputation : Nat := 1000
def maxEnergy : Nat := 100
def faucetAmount : Nat := 250
def faucetCooldownSecs : Nat := 3600
end LeanVerify
