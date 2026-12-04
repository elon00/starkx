import LeanVerify.Invariants
namespace LeanVerify
theorem starkx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : starkxMint st amt val = none := by
  simp [starkxMint, hLock]

theorem starkx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * starkxUnitCostWei) : starkxMint st amt val = none := by
  unfold starkxMint
  simp [Nat.not_le_of_lt hUnder]

theorem starkx_zero_owner_rejected (st : ContractState) :
    starkxAcceptOwner st 0 = none := by
  simp [starkxAcceptOwner]
end LeanVerify
