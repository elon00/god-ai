-- Grounded in god-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def god_aiUnitCostWei : Nat := 1
def god_aiMaxCap : Nat := 10000
def god_aiDecimals : Nat := 9
inductive GodAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
