import LeanVerify.Transitions
namespace LeanVerify
def delphixSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= delphixMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
