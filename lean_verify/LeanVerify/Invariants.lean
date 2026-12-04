import LeanVerify.Transitions
namespace LeanVerify
def duelxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= duelxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
