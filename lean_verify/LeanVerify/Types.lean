-- Grounded in solana-insurance-ai (contracts/SolanaInsurancePolicy.sol, src/main.rs, src/solana_actuary_agent.py, tests/reality_check_harness.py)
namespace LeanVerify
def solana_insurance_aiUnitCostWei : Nat := 100000
def solana_insurance_aiMaxCap : Nat := 10000
def solana_insurance_aiDecimals : Nat := 9
inductive SolanaInsuranceAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
