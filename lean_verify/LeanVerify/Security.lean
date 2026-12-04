import LeanVerify.Invariants
namespace LeanVerify
theorem anten_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : antenMint st amt val = none := by
  simp [antenMint, hLock]

theorem anten_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * antenUnitCostWei) : antenMint st amt val = none := by
  unfold antenMint
  simp [Nat.not_le_of_lt hUnder]

theorem anten_zero_owner_rejected (st : ContractState) :
    antenAcceptOwner st 0 = none := by
  simp [antenAcceptOwner]
end LeanVerify
