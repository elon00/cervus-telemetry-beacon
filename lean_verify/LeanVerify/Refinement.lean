import LeanVerify.Correctness
namespace LeanVerify
def cervus_telemetry_beaconInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cervus_telemetry_beaconMint cervus_telemetry_beaconInit 2 (2 * cervus_telemetry_beaconUnitCostWei)).isSome = true := by decide
example : cervus_telemetry_beaconMint { cervus_telemetry_beaconInit with locked := 2 } 1 cervus_telemetry_beaconUnitCostWei = none := by decide
example : cervus_telemetry_beaconAcceptOwner cervus_telemetry_beaconInit 0 = none := by decide
end LeanVerify
