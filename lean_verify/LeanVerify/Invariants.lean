import LeanVerify.Transitions
namespace LeanVerify
def inflatx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= inflatx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
