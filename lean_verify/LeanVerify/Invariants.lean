import LeanVerify.Transitions
namespace LeanVerify
def titanmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= titanmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
