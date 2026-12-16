#include <vector>
#include <string>
#include <windows.h>

struct ObjectName { char data[64]; };
struct FVector { float X, Y, Z; };
struct FTransform { float M[4][4]; };

template <typename T>
T readmemory(DWORD addr) {
    T buffer{};
    ReadProcessMemory(GetCurrentProcess(), (LPCVOID)addr, &buffer, sizeof(T), nullptr);
    return buffer;
}

std::wstring GetEntityType(long gNames, long id) {
    DWORD gname = readmemory<DWORD>(gNames);
    DWORD fNamePtr = readmemory<DWORD>(gname + int(id / 16384) * 0x4);
    DWORD fName = readmemory<DWORD>(fNamePtr + int(id % 16384) * 0x4);
    ObjectName pBuffer = readmemory<ObjectName>(fName + 0x8);

    std::wstring ws;
    for (int i = 0; i < 64 && pBuffer.data[i] != '\0'; i++)
        ws += wchar_t(pBuffer.data[i]);
    return ws;
}

FTransform GetBoneIndex(DWORD skeletalMesh, int indexnum, DWORD offsets_CachedComponentSpaceTransforms) {
    DWORD boneAddr = readmemory<DWORD>(skeletalMesh + offsets_CachedComponentSpaceTransforms);
    return readmemory<FTransform>(boneAddr + indexnum * sizeof(FTransform));
}

FVector GetBoneWorldPosition(DWORD skeletalMesh, int index, DWORD offsets_Mesh, DWORD offsets_CachedComponentSpaceTransforms) {
    FTransform bone = GetBoneIndex(skeletalMesh, index, offsets_CachedComponentSpaceTransforms);
    FTransform componentToWorld = readmemory<FTransform>(skeletalMesh + offsets_Mesh + 0x10);
    FVector pos;
    pos.X = bone.M[3][0] + componentToWorld.M[3][0];
    pos.Y = bone.M[3][1] + componentToWorld.M[3][1];
    pos.Z = bone.M[3][2] + componentToWorld.M[3][2];
    return pos;
}

void SkullDraw(std::vector<FVector>& bones, auto WorldToScreen, auto DrawVertex) {
    std::vector<FVector> screenPos(bones.size());
    for (size_t i = 0; i < bones.size(); i++)
        WorldToScreen(bones[i], screenPos[i]);
    for (size_t i = 0; i < screenPos.size() - 1; i += 2)
        DrawVertex(screenPos[i], screenPos[i+1]);
}

void ProcessEntities(DWORD uWorld, DWORD offsets_PersistentLevel, DWORD offsets_RootComponent) {
    DWORD Level = readmemory<DWORD>(uWorld + offsets_PersistentLevel);
    DWORD entityEntry = readmemory<DWORD>(Level + 112);
    DWORD entityCount = readmemory<DWORD>(Level + 120);

    for (DWORD i = 0; i < entityCount; i++) {
        DWORD entityAddv = readmemory<DWORD>(entityEntry + i * 4);
        if (!entityAddv || entityAddv == -1) continue;

        DWORD entityStruct = readmemory<DWORD>(entityAddv + 16);
        DWORD playerWorld = readmemory<DWORD>(entityAddv + offsets_RootComponent);
        std::wstring entityName = GetEntityType(0x12345678, entityStruct);
    }
}