import LeanVerify.Transitions
namespace LeanVerify
def optimamSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= optimamMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
