import LeanVerify.State
namespace LeanVerify
def halcyon_tranquility_balancerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * halcyon_tranquility_balancerUnitCostWei then none
  else if st.totalSupply + amount > halcyon_tranquility_balancerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def halcyon_tranquility_balancerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
