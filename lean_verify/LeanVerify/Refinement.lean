import LeanVerify.Correctness
namespace LeanVerify
def solana_insurance_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solana_insurance_aiMint solana_insurance_aiInit 2 (2 * solana_insurance_aiUnitCostWei)).isSome = true := by decide
example : solana_insurance_aiMint { solana_insurance_aiInit with locked := 2 } 1 solana_insurance_aiUnitCostWei = none := by decide
example : solana_insurance_aiAcceptOwner solana_insurance_aiInit 0 = none := by decide
end LeanVerify
