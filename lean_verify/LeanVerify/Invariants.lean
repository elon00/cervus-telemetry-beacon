import LeanVerify.Transitions
namespace LeanVerify
def cervus_telemetry_beaconSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cervus_telemetry_beaconMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
