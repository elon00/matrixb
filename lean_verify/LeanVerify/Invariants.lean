import LeanVerify.Transitions
namespace LeanVerify
def matrixbSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= matrixbMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
