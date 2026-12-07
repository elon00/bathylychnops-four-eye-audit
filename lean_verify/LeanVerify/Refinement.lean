import LeanVerify.Correctness
namespace LeanVerify
def bathylychnops_four_eye_auditInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bathylychnops_four_eye_auditMint bathylychnops_four_eye_auditInit 2 (2 * bathylychnops_four_eye_auditUnitCostWei)).isSome = true := by decide
example : bathylychnops_four_eye_auditMint { bathylychnops_four_eye_auditInit with locked := 2 } 1 bathylychnops_four_eye_auditUnitCostWei = none := by decide
example : bathylychnops_four_eye_auditAcceptOwner bathylychnops_four_eye_auditInit 0 = none := by decide
end LeanVerify
