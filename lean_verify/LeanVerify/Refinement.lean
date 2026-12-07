import LeanVerify.Correctness
namespace LeanVerify
def halcyon_tranquility_balancerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (halcyon_tranquility_balancerMint halcyon_tranquility_balancerInit 2 (2 * halcyon_tranquility_balancerUnitCostWei)).isSome = true := by decide
example : halcyon_tranquility_balancerMint { halcyon_tranquility_balancerInit with locked := 2 } 1 halcyon_tranquility_balancerUnitCostWei = none := by decide
example : halcyon_tranquility_balancerAcceptOwner halcyon_tranquility_balancerInit 0 = none := by decide
end LeanVerify
