#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLAttributeContribution
{
struct type_AttributeContribution
{
    inline static constexpr wchar_t path[] = L"/Script/OLAttributeContribution.AttributeContribution";
    inline static constexpr wchar_t field_Amount[] = L"Amount";
    inline static constexpr wchar_t field_AmountDecayPerSecond[] = L"AmountDecayPerSecond";
    inline static constexpr wchar_t field_ID[] = L"ID";
    inline static constexpr wchar_t field_SecondsDurationInitial[] = L"SecondsDurationInitial";
    inline static constexpr wchar_t field_SecondsRemaining[] = L"SecondsRemaining";
    inline static constexpr wchar_t field_Source[] = L"Source";
};

struct type_AttributeContributionAggregateComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLAttributeContribution.AttributeContributionAggregateComponent";
    inline static constexpr wchar_t fn_AddContribution[] = L"/Script/OLAttributeContribution.AttributeContributionAggregateComponent:AddContribution";
    inline static constexpr wchar_t fn_AddResponder[] = L"/Script/OLAttributeContribution.AttributeContributionAggregateComponent:AddResponder";
    inline static constexpr wchar_t fn_AddSource[] = L"/Script/OLAttributeContribution.AttributeContributionAggregateComponent:AddSource";
    inline static constexpr wchar_t fn_GetActiveContributions[] = L"/Script/OLAttributeContribution.AttributeContributionAggregateComponent:GetActiveContributions";
    inline static constexpr wchar_t fn_HasContribution[] = L"/Script/OLAttributeContribution.AttributeContributionAggregateComponent:HasContribution";
    inline static constexpr wchar_t field_Responders[] = L"Responders";
    inline static constexpr wchar_t field_Sources[] = L"Sources";
};

struct type_AttributeContributionLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLAttributeContribution.AttributeContributionLibrary";
    inline static constexpr wchar_t fn_Make[] = L"/Script/OLAttributeContribution.AttributeContributionLibrary:Make";
};

struct type_AttributeContributionResponder
{
    inline static constexpr wchar_t path[] = L"/Script/OLAttributeContribution.AttributeContributionResponder";
    inline static constexpr wchar_t fn_Initialize[] = L"/Script/OLAttributeContribution.AttributeContributionResponder:Initialize";
    inline static constexpr wchar_t fn_Respond[] = L"/Script/OLAttributeContribution.AttributeContributionResponder:Respond";
};

struct type_AttributeContributionSource
{
    inline static constexpr wchar_t path[] = L"/Script/OLAttributeContribution.AttributeContributionSource";
    inline static constexpr wchar_t fn_ApplyContribution[] = L"/Script/OLAttributeContribution.AttributeContributionSource:ApplyContribution";
    inline static constexpr wchar_t fn_ApplyContributionMomentarily[] = L"/Script/OLAttributeContribution.AttributeContributionSource:ApplyContributionMomentarily";
    inline static constexpr wchar_t fn_ApplyContributionRaw[] = L"/Script/OLAttributeContribution.AttributeContributionSource:ApplyContributionRaw";
    inline static constexpr wchar_t fn_ApplyContributionWithDuration[] = L"/Script/OLAttributeContribution.AttributeContributionSource:ApplyContributionWithDuration";
    inline static constexpr wchar_t fn_ClearContribution[] = L"/Script/OLAttributeContribution.AttributeContributionSource:ClearContribution";
    inline static constexpr wchar_t fn_ClearContributionId[] = L"/Script/OLAttributeContribution.AttributeContributionSource:ClearContributionId";
    inline static constexpr wchar_t fn_GetAggregateComponent[] = L"/Script/OLAttributeContribution.AttributeContributionSource:GetAggregateComponent";
    inline static constexpr wchar_t fn_GetOwningActor[] = L"/Script/OLAttributeContribution.AttributeContributionSource:GetOwningActor";
    inline static constexpr wchar_t fn_OnInitialized[] = L"/Script/OLAttributeContribution.AttributeContributionSource:OnInitialized";
    inline static constexpr wchar_t fn_Tick[] = L"/Script/OLAttributeContribution.AttributeContributionSource:Tick";
    inline static constexpr wchar_t field_AggregateComponent[] = L"AggregateComponent";
    inline static constexpr wchar_t field_ContributionId[] = L"ContributionId";
    inline static constexpr wchar_t field_bShouldTick[] = L"bShouldTick";
};

}
