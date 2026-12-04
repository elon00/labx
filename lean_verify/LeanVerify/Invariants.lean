import LeanVerify.Transitions
namespace LeanVerify
def labxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= labxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
