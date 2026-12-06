-- Grounded in bathylychnops-four-eye-audit (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bathylychnops_four_eye_auditUnitCostWei : Nat := 100000
def bathylychnops_four_eye_auditMaxCap : Nat := 10000
def bathylychnops_four_eye_auditDecimals : Nat := 18
inductive BathylychnopsFourEyeAuditErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
