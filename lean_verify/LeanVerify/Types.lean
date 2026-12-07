-- Grounded in halcyon-tranquility-balancer (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def halcyon_tranquility_balancerUnitCostWei : Nat := 100000
def halcyon_tranquility_balancerMaxCap : Nat := 10000
def halcyon_tranquility_balancerDecimals : Nat := 18
inductive HalcyonTranquilityBalancerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
