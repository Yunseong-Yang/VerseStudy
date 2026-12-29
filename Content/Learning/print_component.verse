# Copyright Epic Games, Inc. All Rights Reserved.

using { /Verse.org }
using { /Verse.org/Native }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/Colors }
using { /UnrealEngine.com/Temporary/Diagnostics }

# 단순히 메시지를 프린트 하기 위한 컴포넌트
print_component<public> := class<final_super>(component):
    
    # 멤버 함수 선언법
    Print30(Message:string, ?Duration:float = 30.0):void = 
        Print(Message, ?Duration := Duration)

    # 멤버 함수 내에 기본값 인자를 넣으려면 앞에 '?'를 붙여야 한다.
    PrintColor(?Message:string = "", ?Duration:float = 30.0, ?Color : color = NamedColors.Blue):void =
        Print(Message, ?Duration := Duration, ?Color := Color)

    
    OnBeginSimulation<override>():void =

        (super:)OnBeginSimulation()

        Print30("Hello")
        # 기본값 인자가 들어있는 값을 수정하려면 호출하는 쪽에서 이름을 명시해줘야 한다.
        # 기본값 매개변수의 순서가 달라도 인식한다.
        PrintColor(?Color := NamedColors.Black, ?Duration := 20.0, ?Message := "It's Black")
        PrintFree()


# 클래스 외부로 함수를 호출할 수도 있다.
PrintFree() : void =
    Print("I'm Free!")