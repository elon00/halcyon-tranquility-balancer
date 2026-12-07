import LeanVerify.Invariants
namespace LeanVerify
theorem halcyon_tranquility_balancer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : halcyon_tranquility_balancerMint st amt val = none := by
  simp [halcyon_tranquility_balancerMint, hLock]

theorem halcyon_tranquility_balancer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * halcyon_tranquility_balancerUnitCostWei) : halcyon_tranquility_balancerMint st amt val = none := by
  unfold halcyon_tranquility_balancerMint
  simp [Nat.not_le_of_lt hUnder]

theorem halcyon_tranquility_balancer_zero_owner_rejected (st : ContractState) :
    halcyon_tranquility_balancerAcceptOwner st 0 = none := by
  simp [halcyon_tranquility_balancerAcceptOwner]
end LeanVerify
