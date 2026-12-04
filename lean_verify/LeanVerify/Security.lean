import LeanVerify.Invariants
namespace LeanVerify
theorem matrixb_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : matrixbMint st amt val = none := by
  simp [matrixbMint, hLock]

theorem matrixb_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * matrixbUnitCostWei) : matrixbMint st amt val = none := by
  unfold matrixbMint
  simp [Nat.not_le_of_lt hUnder]

theorem matrixb_zero_owner_rejected (st : ContractState) :
    matrixbAcceptOwner st 0 = none := by
  simp [matrixbAcceptOwner]
end LeanVerify
