import LeanVerify.Transitions
namespace LeanVerify
def murmurSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= murmurMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
