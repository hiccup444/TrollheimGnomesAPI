---@meta
do
--- /Script/OLAttributeContribution.AttributeContribution
---@class TG.Script_OLAttributeContribution_AttributeContribution
---@field Amount number
---@field AmountDecayPerSecond number
---@field ID string
---@field SecondsDurationInitial number
---@field SecondsRemaining number
---@field Source TG.Script_OLAttributeContribution_AttributeContributionSource
local declaration = {}
end

do
--- /Script/OLAttributeContribution.AttributeContributionAggregateComponent
---@class TG.Script_OLAttributeContribution_AttributeContributionAggregateComponent
---@field Responders any
---@field Sources any
---@field AddContribution fun(self: TG.Script_OLAttributeContribution_AttributeContributionAggregateComponent, Contribution: TG.Script_OLAttributeContribution_AttributeContribution)
---@field AddResponder fun(self: TG.Script_OLAttributeContribution_AttributeContributionAggregateComponent, Responder: TG.Script_OLAttributeContribution_AttributeContributionResponder)
---@field AddSource fun(self: TG.Script_OLAttributeContribution_AttributeContributionAggregateComponent, Source: TG.Script_OLAttributeContribution_AttributeContributionSource)
---@field GetActiveContributions fun(self: TG.Script_OLAttributeContribution_AttributeContributionAggregateComponent): any
---@field HasContribution fun(self: TG.Script_OLAttributeContribution_AttributeContributionAggregateComponent, ID: string): boolean
local declaration = {}
end

do
--- /Script/OLAttributeContribution.AttributeContributionLibrary
---@class TG.Script_OLAttributeContribution_AttributeContributionLibrary
---@field Make fun(self: TG.Script_OLAttributeContribution_AttributeContributionLibrary, Source: TG.Script_OLAttributeContribution_AttributeContributionSource, ID: string, Amount: number, AmountDecayPerSecond: number, SecondsDuration: number): TG.Script_OLAttributeContribution_AttributeContribution
local declaration = {}
end

do
--- /Script/OLAttributeContribution.AttributeContributionResponder
---@class TG.Script_OLAttributeContribution_AttributeContributionResponder
---@field Initialize fun(self: TG.Script_OLAttributeContribution_AttributeContributionResponder, AggregateComponent: TG.Script_OLAttributeContribution_AttributeContributionAggregateComponent)
---@field Respond fun(self: TG.Script_OLAttributeContribution_AttributeContributionResponder, AttributeValue: number)
local declaration = {}
end

do
--- /Script/OLAttributeContribution.AttributeContributionSource
---@class TG.Script_OLAttributeContribution_AttributeContributionSource
---@field AggregateComponent TG.Script_OLAttributeContribution_AttributeContributionAggregateComponent
---@field ContributionId string
---@field bShouldTick boolean
---@field ApplyContribution fun(self: TG.Script_OLAttributeContribution_AttributeContributionSource, Amount: number, DecayRate: number)
---@field ApplyContributionMomentarily fun(self: TG.Script_OLAttributeContribution_AttributeContributionSource, Amount: number)
---@field ApplyContributionRaw fun(self: TG.Script_OLAttributeContribution_AttributeContributionSource, Contribution: TG.Script_OLAttributeContribution_AttributeContribution)
---@field ApplyContributionWithDuration fun(self: TG.Script_OLAttributeContribution_AttributeContributionSource, Amount: number, Seconds: number, DecayRate: number)
---@field ClearContribution fun(self: TG.Script_OLAttributeContribution_AttributeContributionSource)
---@field ClearContributionId fun(self: TG.Script_OLAttributeContribution_AttributeContributionSource, ID: string)
---@field GetAggregateComponent fun(self: TG.Script_OLAttributeContribution_AttributeContributionSource): TG.Script_OLAttributeContribution_AttributeContributionAggregateComponent
---@field GetOwningActor fun(self: TG.Script_OLAttributeContribution_AttributeContributionSource): any
---@field OnInitialized fun(self: TG.Script_OLAttributeContribution_AttributeContributionSource)
---@field Tick fun(self: TG.Script_OLAttributeContribution_AttributeContributionSource, DeltaTime: number)
local declaration = {}
end
