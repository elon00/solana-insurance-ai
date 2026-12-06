import LeanVerify.Transitions
namespace LeanVerify
def solana_insurance_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solana_insurance_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
