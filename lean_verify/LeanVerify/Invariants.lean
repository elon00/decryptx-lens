import LeanVerify.Transitions
namespace LeanVerify
def decryptx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= decryptx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
