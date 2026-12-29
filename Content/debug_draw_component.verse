# Copyright Epic Games, Inc. All Rights Reserved.

using { /Verse.org }
using { /Verse.org/Native }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Colors }
using { /UnrealEngine.com/Temporary/Diagnostics }

# enum 정의법. class 내부에 작성하지 않는다는 점을 유의
draw_shape := enum:
    Sphere
    Box

# 디버깅 용 컴포넌트
debug_draw_component<public> := class<final_super>(component):
    DebugDraw : debug_draw = debug_draw {}

    OnBeginSimulation<override>():void =

        (super:)OnBeginSimulation()

        LocRot := GetLocRot()
        Loc := LocRot of 0
        Rot := LocRot of 1

        DrawShape(Loc, Rot)
    
    GetLoc() : vector3 = Entity.GetGlobalTransform().Translation
    GetRot() : rotation = Entity.GetGlobalTransform().Rotation
    GetLocRot() : tuple(vector3, rotation) = (GetLoc(), GetRot())

    DrawShape(Loc : vector3, Rot : rotation) : void =
        DebugDraw.DrawSphere(Loc)