import LeanVerify.Transitions
namespace LeanVerify
def god_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= god_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
