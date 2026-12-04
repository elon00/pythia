import LeanVerify.Invariants
namespace LeanVerify
theorem pythia_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pythiaMint st amt val = none := by
  simp [pythiaMint, hLock]

theorem pythia_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pythiaUnitCostWei) : pythiaMint st amt val = none := by
  unfold pythiaMint
  simp [Nat.not_le_of_lt hUnder]

theorem pythia_zero_owner_rejected (st : ContractState) :
    pythiaAcceptOwner st 0 = none := by
  simp [pythiaAcceptOwner]
end LeanVerify
