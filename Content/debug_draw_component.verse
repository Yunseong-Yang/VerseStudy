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
    @ editable Shape : draw_shape := draw_shape.Sphere
    @ editable DurationPolicy : debug_draw_duration_policy = debug_draw_duration_policy.Persistent

    OnBeginSimulation<override>():void =

        (super:)OnBeginSimulation()

        DrawShape()

        NewLoc := vector3 :
            Left := Entity.GetGlobalTransform().Translation.Left
            Up := Entity.GetGlobalTransform().Translation.Up + 500.0
            Forward := Entity.GetGlobalTransform().Translation.Forward

        DrawShape(NewLoc, Entity.GetGlobalTransform().Rotation)

    DrawShape() : void = 
        Loc := Entity.GetGlobalTransform().Translation
        Rot := Entity.GetGlobalTransform().Rotation

        DebugDraw.DrawSphere(Loc, ?DrawDurationPolicy := DurationPolicy)

    DrawShape(Loc : vector3, Rot : rotation) : void =
        case(Shape):
            draw_shape.Sphere => DebugDraw.DrawSphere(Loc, ?DrawDurationPolicy := DurationPolicy)
            draw_shape.Box => DebugDraw.DrawBox(Loc, Rot, ?DrawDurationPolicy := DurationPolicy)