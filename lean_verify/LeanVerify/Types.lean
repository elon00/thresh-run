-- Grounded in thresh-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thresh_runUnitCostWei : Nat := 100000
def thresh_runMaxCap : Nat := 10000
def thresh_runDecimals : Nat := 18
inductive ThreshRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
