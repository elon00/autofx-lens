import LeanVerify.Transitions
namespace LeanVerify
def autofx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= autofx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
