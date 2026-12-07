import LeanVerify.Transitions
namespace LeanVerify
def bathylychnops_four_eye_auditSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bathylychnops_four_eye_auditMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
