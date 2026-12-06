import LeanVerify.Correctness
namespace LeanVerify
def pipedeploy_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pipedeploy_kitMint pipedeploy_kitInit 2 (2 * pipedeploy_kitUnitCostWei)).isSome = true := by decide
example : pipedeploy_kitMint { pipedeploy_kitInit with locked := 2 } 1 pipedeploy_kitUnitCostWei = none := by decide
example : pipedeploy_kitAcceptOwner pipedeploy_kitInit 0 = none := by decide
end LeanVerify
