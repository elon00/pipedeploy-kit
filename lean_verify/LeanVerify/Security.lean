import LeanVerify.Invariants
namespace LeanVerify
theorem pipedeploy_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pipedeploy_kitMint st amt val = none := by
  simp [pipedeploy_kitMint, hLock]

theorem pipedeploy_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pipedeploy_kitUnitCostWei) : pipedeploy_kitMint st amt val = none := by
  unfold pipedeploy_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem pipedeploy_kit_zero_owner_rejected (st : ContractState) :
    pipedeploy_kitAcceptOwner st 0 = none := by
  simp [pipedeploy_kitAcceptOwner]
end LeanVerify
