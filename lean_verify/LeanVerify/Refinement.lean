import LeanVerify.Correctness
namespace LeanVerify
def geoloc_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (geoloc_gateMint geoloc_gateInit 2 (2 * geoloc_gateUnitCostWei)).isSome = true := by decide
example : geoloc_gateMint { geoloc_gateInit with locked := 2 } 1 geoloc_gateUnitCostWei = none := by decide
example : geoloc_gateAcceptOwner geoloc_gateInit 0 = none := by decide
end LeanVerify
