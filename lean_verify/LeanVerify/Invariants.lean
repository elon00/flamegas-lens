import LeanVerify.Transitions
namespace LeanVerify
def flamegas_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flamegas_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
