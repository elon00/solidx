import LeanVerify.Transitions
namespace LeanVerify
def solidxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solidxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
