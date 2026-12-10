#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLInteraction
{
struct type_CollisionSnapshot
{
    inline static constexpr wchar_t path[] = L"/Script/OLInteraction.CollisionSnapshot";
};

struct type_CollisionSnapshots
{
    inline static constexpr wchar_t path[] = L"/Script/OLInteraction.CollisionSnapshots";
};

struct type_InstancedMeshInteractableData
{
    inline static constexpr wchar_t path[] = L"/Script/OLInteraction.InstancedMeshInteractableData";
    inline static constexpr wchar_t field_Actor[] = L"Actor";
    inline static constexpr wchar_t field_MeshInstancedSnapshots[] = L"MeshInstancedSnapshots";
};

struct type_InteractableCollisionSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLInteraction.InteractableCollisionSettings";
    inline static constexpr wchar_t field_CollisionChannel[] = L"CollisionChannel";
};

struct type_MeshInstancedSnapshots
{
    inline static constexpr wchar_t path[] = L"/Script/OLInteraction.MeshInstancedSnapshots";
    inline static constexpr wchar_t field_Indices[] = L"Indices";
    inline static constexpr wchar_t field_InteractableFoliage[] = L"InteractableFoliage";
};

struct type_OL_InteractableFoliage
{
    inline static constexpr wchar_t path[] = L"/Script/OLInteraction.OL_InteractableFoliage";
    inline static constexpr wchar_t fn_GetComponentAndIndex[] = L"/Script/OLInteraction.OL_InteractableFoliage:GetComponentAndIndex";
    inline static constexpr wchar_t fn_GetMesh[] = L"/Script/OLInteraction.OL_InteractableFoliage:GetMesh";
    inline static constexpr wchar_t field_Index[] = L"Index";
    inline static constexpr wchar_t field_InstancedStaticMeshComponent[] = L"InstancedStaticMeshComponent";
    inline static constexpr wchar_t field_MeshComponent[] = L"MeshComponent";
};

struct type_OL_InteractableFoliageActorPool
{
    inline static constexpr wchar_t path[] = L"/Script/OLInteraction.OL_InteractableFoliageActorPool";
    inline static constexpr wchar_t field_Pool[] = L"Pool";
};

struct type_OL_InteractionSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLInteraction.OL_InteractionSubsystem";
    inline static constexpr wchar_t fn_ApplyCollisionToActor[] = L"/Script/OLInteraction.OL_InteractionSubsystem:ApplyCollisionToActor";
    inline static constexpr wchar_t fn_ApplyCollisionToFoliage[] = L"/Script/OLInteraction.OL_InteractionSubsystem:ApplyCollisionToFoliage";
    inline static constexpr wchar_t fn_FilterTraceResultByValidSnapshots[] = L"/Script/OLInteraction.OL_InteractionSubsystem:FilterTraceResultByValidSnapshots";
    inline static constexpr wchar_t fn_GetActorsWithEnabledCollision[] = L"/Script/OLInteraction.OL_InteractionSubsystem:GetActorsWithEnabledCollision";
    inline static constexpr wchar_t field_ActorCollisions[] = L"ActorCollisions";
    inline static constexpr wchar_t field_ActorPool[] = L"ActorPool";
    inline static constexpr wchar_t field_MeshInstanceCollisions[] = L"MeshInstanceCollisions";
};

struct type_PooledFoliageActors
{
    inline static constexpr wchar_t path[] = L"/Script/OLInteraction.PooledFoliageActors";
    inline static constexpr wchar_t field_Actors[] = L"Actors";
};

struct type_SnapshotCollisionConfig
{
    inline static constexpr wchar_t path[] = L"/Script/OLInteraction.SnapshotCollisionConfig";
};

}
