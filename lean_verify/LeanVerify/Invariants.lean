import LeanVerify.Transitions
namespace LeanVerify
def pythiaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pythiaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
