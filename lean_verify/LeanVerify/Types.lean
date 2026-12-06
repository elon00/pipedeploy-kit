-- Grounded in pipedeploy-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pipedeploy_kitUnitCostWei : Nat := 100000
def pipedeploy_kitMaxCap : Nat := 10000
def pipedeploy_kitDecimals : Nat := 18
inductive PipedeployKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
