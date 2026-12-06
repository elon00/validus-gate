-- Grounded in validus-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def validus_gateUnitCostWei : Nat := 100000
def validus_gateMaxCap : Nat := 10000
def validus_gateDecimals : Nat := 18
inductive ValidusGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
