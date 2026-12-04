import LeanVerify.Transitions
namespace LeanVerify
def tacitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tacitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
