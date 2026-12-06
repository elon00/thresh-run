import LeanVerify.Invariants
namespace LeanVerify
theorem thresh_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thresh_runMint st amt val = none := by
  simp [thresh_runMint, hLock]

theorem thresh_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thresh_runUnitCostWei) : thresh_runMint st amt val = none := by
  unfold thresh_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem thresh_run_zero_owner_rejected (st : ContractState) :
    thresh_runAcceptOwner st 0 = none := by
  simp [thresh_runAcceptOwner]
end LeanVerify
