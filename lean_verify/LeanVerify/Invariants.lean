import LeanVerify.Transitions
namespace LeanVerify
def battleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= battleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
