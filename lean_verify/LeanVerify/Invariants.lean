import LeanVerify.Transitions
namespace LeanVerify
def halcyon_tranquility_balancerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= halcyon_tranquility_balancerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
