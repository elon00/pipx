import LeanVerify.Transitions
namespace LeanVerify
def pipxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pipxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
