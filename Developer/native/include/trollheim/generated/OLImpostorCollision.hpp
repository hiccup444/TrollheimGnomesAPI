#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLImpostorCollision
{
struct type_OL_HitProcessor
{
    inline static constexpr wchar_t path[] = L"/Script/OLImpostorCollision.OL_HitProcessor";
    inline static constexpr wchar_t field_ProcessorClass[] = L"ProcessorClass";
};

struct type_OL_ImpostorCollisionActor
{
    inline static constexpr wchar_t path[] = L"/Script/OLImpostorCollision.OL_ImpostorCollisionActor";
    inline static constexpr wchar_t field_InstanceIndex[] = L"InstanceIndex";
    inline static constexpr wchar_t field_OwnerObject[] = L"OwnerObject";
};

struct type_OL_ImpostorCollisionSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLImpostorCollision.OL_ImpostorCollisionSettings";
    inline static constexpr wchar_t field_ActorPoolStartCount[] = L"ActorPoolStartCount";
};

struct type_OL_ImpostorCollisionSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLImpostorCollision.OL_ImpostorCollisionSubsystem";
    inline static constexpr wchar_t fn_QueryAndLockImpostorCollision[] = L"/Script/OLImpostorCollision.OL_ImpostorCollisionSubsystem:QueryAndLockImpostorCollision";
    inline static constexpr wchar_t fn_UnlockImpostorCollisions[] = L"/Script/OLImpostorCollision.OL_ImpostorCollisionSubsystem:UnlockImpostorCollisions";
    inline static constexpr wchar_t field_GridQuerySubsystem[] = L"GridQuerySubsystem";
};

struct type_OL_ImpostorHandle
{
    inline static constexpr wchar_t path[] = L"/Script/OLImpostorCollision.OL_ImpostorHandle";
};

struct type_OL_ImpostorPool
{
    inline static constexpr wchar_t path[] = L"/Script/OLImpostorCollision.OL_ImpostorPool";
    inline static constexpr wchar_t field_AvailableActors[] = L"AvailableActors";
    inline static constexpr wchar_t field_ReservedActors[] = L"ReservedActors";
};

struct type_OL_PooledObject
{
    inline static constexpr wchar_t path[] = L"/Script/OLImpostorCollision.OL_PooledObject";
    inline static constexpr wchar_t field_PooledActor[] = L"PooledActor";
};

}
