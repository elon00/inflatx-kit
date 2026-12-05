import LeanVerify.Invariants
namespace LeanVerify
theorem inflatx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : inflatx_kitMint st amt val = none := by
  simp [inflatx_kitMint, hLock]

theorem inflatx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * inflatx_kitUnitCostWei) : inflatx_kitMint st amt val = none := by
  unfold inflatx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem inflatx_kit_zero_owner_rejected (st : ContractState) :
    inflatx_kitAcceptOwner st 0 = none := by
  simp [inflatx_kitAcceptOwner]
end LeanVerify
