import LeanVerify.State
namespace LeanVerify
def cervus_telemetry_beaconMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * cervus_telemetry_beaconUnitCostWei then none
  else if st.totalSupply + amount > cervus_telemetry_beaconMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def cervus_telemetry_beaconAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
