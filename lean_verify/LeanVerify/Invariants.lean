import LeanVerify.Transitions
namespace LeanVerify
def thresh_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thresh_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
