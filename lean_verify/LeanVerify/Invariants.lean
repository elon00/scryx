import LeanVerify.Transitions
namespace LeanVerify
def scryxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= scryxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
