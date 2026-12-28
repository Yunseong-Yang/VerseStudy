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
    OnBeginSimulation<override>():void =

        (super:)OnBeginSimulation()

        # debug_draw의 객체 만들기
        DebugDraw:debug_draw = debug_draw{}

        # draw_shape enum 객체 만들기. 기본값은 Sphere로
        Shape:draw_shape = draw_shape.Sphere

        # 엔티티의 전역 좌표를 가져옴
        
        Loc := Entity.GetGlobalTransform().Translation
        Rot := Entity.GetGlobalTransform().Rotation
        
        # enum에 따른 케이스 처리. 실패할 수 있는 case는 if로 분리하는 등 실패에 대한 케이스도 처리해야 함
        # 실패 케이스를 처리하지 않으면 컴파일 에러
        case (Shape):
            draw_shape.Sphere => DebugDraw.DrawSphere(Loc)
            draw_shape.Box => DebugDraw.DrawBox(Loc, Rot)