import LeanVerify.Correctness
namespace LeanVerify
def sampleWallet : AgentWalletState :=
  { isEmergencyLocked := false, singleTxLimit := 100, dailyLimit := 500, spentToday := 200, lastResetDay := 10 }

example : (executeWalletTx sampleWallet true 80 10).isSome = true := by decide
example : (executeWalletTx sampleWallet false 80 10).isNone = true := by decide
example : (executeWalletTx sampleWallet true 150 10).isNone = true := by decide
example : maxReputation = 1000 /\ faucetCooldownSecs = 3600 := by decide
end LeanVerify
