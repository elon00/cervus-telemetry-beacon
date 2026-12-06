-- Grounded in cervus-telemetry-beacon (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cervus_telemetry_beaconUnitCostWei : Nat := 100000
def cervus_telemetry_beaconMaxCap : Nat := 10000
def cervus_telemetry_beaconDecimals : Nat := 18
inductive CervusTelemetryBeaconErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
