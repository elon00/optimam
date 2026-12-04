import LeanVerify.Invariants
namespace LeanVerify
theorem optimam_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : optimamMint st amt val = none := by
  simp [optimamMint, hLock]

theorem optimam_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * optimamUnitCostWei) : optimamMint st amt val = none := by
  unfold optimamMint
  simp [Nat.not_le_of_lt hUnder]

theorem optimam_zero_owner_rejected (st : ContractState) :
    optimamAcceptOwner st 0 = none := by
  simp [optimamAcceptOwner]
end LeanVerify
