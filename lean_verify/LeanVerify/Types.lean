-- Grounded in pelecanus-pouch-aggregator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pelecanus_pouch_aggregatorUnitCostWei : Nat := 100000
def pelecanus_pouch_aggregatorMaxCap : Nat := 10000
def pelecanus_pouch_aggregatorDecimals : Nat := 18
inductive PelecanusPouchAggregatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
