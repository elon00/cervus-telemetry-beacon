import LeanVerify.Invariants
namespace LeanVerify
theorem cervus_telemetry_beacon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cervus_telemetry_beaconMint st amt val = none := by
  simp [cervus_telemetry_beaconMint, hLock]

theorem cervus_telemetry_beacon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cervus_telemetry_beaconUnitCostWei) : cervus_telemetry_beaconMint st amt val = none := by
  unfold cervus_telemetry_beaconMint
  simp [Nat.not_le_of_lt hUnder]

theorem cervus_telemetry_beacon_zero_owner_rejected (st : ContractState) :
    cervus_telemetry_beaconAcceptOwner st 0 = none := by
  simp [cervus_telemetry_beaconAcceptOwner]
end LeanVerify
