import LeanVerify.Correctness
namespace LeanVerify
def inflatx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (inflatx_kitMint inflatx_kitInit 2 (2 * inflatx_kitUnitCostWei)).isSome = true := by decide
example : inflatx_kitMint { inflatx_kitInit with locked := 2 } 1 inflatx_kitUnitCostWei = none := by decide
example : inflatx_kitAcceptOwner inflatx_kitInit 0 = none := by decide
end LeanVerify
