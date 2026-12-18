# Copyright Epic Games, Inc. All Rights Reserved.

using { /Verse.org }
using { /Verse.org/Native }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Colors }
using { /UnrealEngine.com/Temporary/Diagnostics }

# 디버깅 용 컴포넌트
debug_draw_component<public> := class<final_super>(component):

    DebugDraw: debug_draw = debug_draw {}

    # @editable은 에디터에 노출할 수 있는 역할을 하는 지정자로 Variable에 사용
    @editable
    var Color: color = color{}

    OnBeginSimulation<override>():void =

        (super:)OnBeginSimulation()

        # 엔티티의 전역 좌표를 가져옴
        
        Loc := Entity.GetGlobalTransform().Translation
        # Loc2 := vector3 {Left is Loc.Left, Up is Loc.Up + 100.0, Forward is Loc.Forward}


        # 다중 인자를 지원하며 DrawSphere의 정보를 마우스 커서에 올려서 확인 가능
        DebugDraw.DrawSphere(Loc, ?Color := Color)