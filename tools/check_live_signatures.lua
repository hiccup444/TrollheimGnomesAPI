-- Run on the UE4SS game thread with Trollheim's front end loaded.
local api = require("TrollheimAPI")
local function verify(path, parameters, returns, offsets)
    local fn = assert(api.resolve(path), path)
    for i, parameter in ipairs(parameters) do
        -- Query the named field directly, independently of the signature helper's traversal.
        local field = fn:Reflection():GetProperty(parameter.name)
        assert(field:IsValid() and field:GetOffset_Internal() == offsets[i],
            path .. ": unexpected call-frame offset for " .. parameter.name)
    end
    local spec = {path=path, parameters=parameters, returns=returns}
    local ok, reason = api.checkRequirements("1.0.0", {spec})
    assert(ok, reason)
    parameters[1], parameters[2] = parameters[2], parameters[1]
    ok, reason = api.checkRequirements("1.0.0", {spec})
    assert(not ok and reason:find("parameter 1", 1, true), path .. ": accepted swapped parameters")
end

-- Offsets are from the named fields in the Win64 call frames on build 27233514.
verify("/Script/Angelscript.AIControllerBase:CharacterPossessed", {
    {name="OldPawn", type="APawn*"}, {name="NewPawn", type="APawn*"}
}, "void", {0, 8})
verify("/Script/VallhundGame.OL_InteractionFunctionLibrary:ConvertToActorArray", {
    {name="WorldObjectContext", type="UObject*"},
    {name="OutActors", type="TArray<AActor*>", flags=0x100},
    {name="InQueryItems", type="TArray<FOL_GridQueryItem>", flags=0x2}
}, "void", {0, 8, 24})

-- This Blueprint implements UGameplayCueNotify_Static::OnExecute and has additional graph locals.
local radial = "/Game/Blueprints/GameplayCueNotifies/Construction/Validation/GCN_Validation_RadialSphere"
verify(radial .. ".GCN_Validation_RadialSphere_C:OnExecute", {
    {name="MyTarget",type="AActor*"}, {name="Parameters",type="FGameplayCueParameters"}
}, {name="ReturnValue",type="bool",flags=0x400}, {0, 8})
print("Native, AngelScript and Blueprint parameter order passed.\n")
