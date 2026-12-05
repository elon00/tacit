import LeanVerify.Invariants
namespace LeanVerify
theorem tacit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tacitMint st amt val = none := by
  simp [tacitMint, hLock]

theorem tacit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tacitUnitCostWei) : tacitMint st amt val = none := by
  unfold tacitMint
  simp [Nat.not_le_of_lt hUnder]

theorem tacit_zero_owner_rejected (st : ContractState) :
    tacitAcceptOwner st 0 = none := by
  simp [tacitAcceptOwner]
end LeanVerify
