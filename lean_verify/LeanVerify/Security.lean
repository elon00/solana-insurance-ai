import LeanVerify.Invariants
namespace LeanVerify
theorem solana_insurance_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solana_insurance_aiMint st amt val = none := by
  simp [solana_insurance_aiMint, hLock]

theorem solana_insurance_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solana_insurance_aiUnitCostWei) : solana_insurance_aiMint st amt val = none := by
  unfold solana_insurance_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem solana_insurance_ai_zero_owner_rejected (st : ContractState) :
    solana_insurance_aiAcceptOwner st 0 = none := by
  simp [solana_insurance_aiAcceptOwner]
end LeanVerify
