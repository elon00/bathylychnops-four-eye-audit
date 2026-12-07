import LeanVerify.Invariants
namespace LeanVerify
theorem bathylychnops_four_eye_audit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bathylychnops_four_eye_auditMint st amt val = none := by
  simp [bathylychnops_four_eye_auditMint, hLock]

theorem bathylychnops_four_eye_audit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bathylychnops_four_eye_auditUnitCostWei) : bathylychnops_four_eye_auditMint st amt val = none := by
  unfold bathylychnops_four_eye_auditMint
  simp [Nat.not_le_of_lt hUnder]

theorem bathylychnops_four_eye_audit_zero_owner_rejected (st : ContractState) :
    bathylychnops_four_eye_auditAcceptOwner st 0 = none := by
  simp [bathylychnops_four_eye_auditAcceptOwner]
end LeanVerify
