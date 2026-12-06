import LeanVerify.Security
namespace LeanVerify
theorem bathylychnops_four_eye_audit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bathylychnops_four_eye_auditMint st amt val = some st') :
    st'.totalSupply <= bathylychnops_four_eye_auditMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bathylychnops_four_eye_auditMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bathylychnops_four_eye_audit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bathylychnops_four_eye_auditMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bathylychnops_four_eye_auditMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
