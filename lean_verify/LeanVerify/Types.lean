-- Grounded in qmoosa-synthetics-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_synthetics_engineUnitCostWei : Nat := 100000
def qmoosa_synthetics_engineMaxCap : Nat := 10000
def qmoosa_synthetics_engineDecimals : Nat := 18
inductive QmoosaSyntheticsEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
