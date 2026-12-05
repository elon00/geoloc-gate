-- Grounded in geoloc-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def geoloc_gateUnitCostWei : Nat := 100000
def geoloc_gateMaxCap : Nat := 10000
def geoloc_gateDecimals : Nat := 18
inductive GeolocGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
