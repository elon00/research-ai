-- Grounded in research-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def research_aiUnitCostWei : Nat := 1
def research_aiMaxCap : Nat := 10000
def research_aiDecimals : Nat := 9
inductive ResearchAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
