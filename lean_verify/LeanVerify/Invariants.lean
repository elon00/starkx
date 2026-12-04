import LeanVerify.Transitions
namespace LeanVerify
def starkxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= starkxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
