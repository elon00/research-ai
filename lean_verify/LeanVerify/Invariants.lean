import LeanVerify.Transitions
namespace LeanVerify
def research_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= research_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
