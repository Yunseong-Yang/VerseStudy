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

    @editable
    DurationPolicy : debug_draw_duration_policy = debug_draw_duration_policy.Persistent
    
    OnBeginSimulation<override>():void =

        (super:)OnBeginSimulation()

        DrawShape(GetLocRotPol())
    
    GetLoc() : vector3 = Entity.GetGlobalTransform().Translation
    GetRot() : rotation = Entity.GetGlobalTransform().Rotation
    GetLocRot() : tuple(vector3, rotation) = (GetLoc(), GetRot())
    GetLocRotPol() : tuple(vector3, rotation, debug_draw_duration_policy) = (GetLocRot()(0), GetLocRot()(1), DurationPolicy)

    DrawShape<public>(Loc : vector3, Rot : rotation, Pol : debug_draw_duration_policy) : void =
        DebugDraw.DrawBox(Loc, Rot, ?DrawDurationPolicy := Pol)

    DrawShape<public>() : void =
        DrawShape(GetLocRotPol())