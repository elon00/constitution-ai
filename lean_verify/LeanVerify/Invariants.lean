import LeanVerify.Transitions
namespace LeanVerify
def constitution_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= constitution_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
