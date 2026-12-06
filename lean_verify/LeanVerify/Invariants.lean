import LeanVerify.Transitions
namespace LeanVerify
def pipedeploy_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pipedeploy_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
