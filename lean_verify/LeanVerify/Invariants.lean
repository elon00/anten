import LeanVerify.Transitions
namespace LeanVerify
def antenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= antenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
