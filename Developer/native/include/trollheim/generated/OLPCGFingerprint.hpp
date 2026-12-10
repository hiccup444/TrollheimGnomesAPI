#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLPCGFingerprint
{
struct type_OL_PCGAttributeFingerprint
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGFingerprint.OL_PCGAttributeFingerprint";
    inline static constexpr wchar_t field_Crc[] = L"Crc";
    inline static constexpr wchar_t field_Name[] = L"Name";
};

struct type_OL_PCGCaptureFingerprint
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGFingerprint.OL_PCGCaptureFingerprint";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_bIncludeMetadata[] = L"bIncludeMetadata";
};

struct type_OL_PCGDataFingerprint
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGFingerprint.OL_PCGDataFingerprint";
    inline static constexpr wchar_t field_Attributes[] = L"Attributes";
    inline static constexpr wchar_t field_Bounds[] = L"Bounds";
    inline static constexpr wchar_t field_DataClass[] = L"DataClass";
    inline static constexpr wchar_t field_NumPoints[] = L"NumPoints";
    inline static constexpr wchar_t field_OrderCrc[] = L"OrderCrc";
    inline static constexpr wchar_t field_Pin[] = L"Pin";
    inline static constexpr wchar_t field_Tags[] = L"Tags";
};

struct type_OL_PCGFingerprintSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGFingerprint.OL_PCGFingerprintSettings";
    inline static constexpr wchar_t field_BoundsTolerance[] = L"BoundsTolerance";
    inline static constexpr wchar_t field_DefaultLabel[] = L"DefaultLabel";
    inline static constexpr wchar_t field_IgnoreAttributes[] = L"IgnoreAttributes";
    inline static constexpr wchar_t field_IncludeAttributes[] = L"IncludeAttributes";
    inline static constexpr wchar_t field_bIgnorePointOrder[] = L"bIgnorePointOrder";
    inline static constexpr wchar_t field_bRequireSameAttributeSet[] = L"bRequireSameAttributeSet";
};

struct type_OL_PCGFingerprintSnapshot
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGFingerprint.OL_PCGFingerprintSnapshot";
    inline static constexpr wchar_t field_FormatVersion[] = L"FormatVersion";
    inline static constexpr wchar_t field_GraphName[] = L"GraphName";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_Partitions[] = L"Partitions";
};

struct type_OL_PCGFingerprintSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGFingerprint.OL_PCGFingerprintSubsystem";
};

struct type_OL_PCGPartitionFingerprint
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGFingerprint.OL_PCGPartitionFingerprint";
    inline static constexpr wchar_t field_Data[] = L"Data";
    inline static constexpr wchar_t field_GridCoord[] = L"GridCoord";
    inline static constexpr wchar_t field_GridSize[] = L"GridSize";
};

struct type_OL_PCGResourceFingerprint
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGFingerprint.OL_PCGResourceFingerprint";
    inline static constexpr wchar_t field_Crc[] = L"Crc";
    inline static constexpr wchar_t field_NumActors[] = L"NumActors";
    inline static constexpr wchar_t field_NumInstances[] = L"NumInstances";
    inline static constexpr wchar_t field_NumResources[] = L"NumResources";
    inline static constexpr wchar_t field_NumSplinePoints[] = L"NumSplinePoints";
};

}
