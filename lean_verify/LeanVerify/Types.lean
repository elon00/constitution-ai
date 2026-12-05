-- Grounded in constitution-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def constitution_aiUnitCostWei : Nat := 1
def constitution_aiMaxCap : Nat := 10000
def constitution_aiDecimals : Nat := 9
inductive ConstitutionAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
