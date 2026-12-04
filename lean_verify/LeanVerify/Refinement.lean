import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_synthetics_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_synthetics_engineMint qmoosa_synthetics_engineInit 2 (2 * qmoosa_synthetics_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_synthetics_engineMint { qmoosa_synthetics_engineInit with locked := 2 } 1 qmoosa_synthetics_engineUnitCostWei = none := by decide
example : qmoosa_synthetics_engineAcceptOwner qmoosa_synthetics_engineInit 0 = none := by decide
end LeanVerify
