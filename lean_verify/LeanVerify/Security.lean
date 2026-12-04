import LeanVerify.Invariants
namespace LeanVerify
theorem titanm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : titanmMint st amt val = none := by
  simp [titanmMint, hLock]

theorem titanm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * titanmUnitCostWei) : titanmMint st amt val = none := by
  unfold titanmMint
  simp [Nat.not_le_of_lt hUnder]

theorem titanm_zero_owner_rejected (st : ContractState) :
    titanmAcceptOwner st 0 = none := by
  simp [titanmAcceptOwner]
end LeanVerify
