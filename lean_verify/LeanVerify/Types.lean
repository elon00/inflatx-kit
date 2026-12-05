-- Grounded in inflatx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def inflatx_kitUnitCostWei : Nat := 100000
def inflatx_kitMaxCap : Nat := 10000
def inflatx_kitDecimals : Nat := 18
inductive InflatxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
