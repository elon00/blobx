import LeanVerify.Transitions
namespace LeanVerify
def blobxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blobxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
