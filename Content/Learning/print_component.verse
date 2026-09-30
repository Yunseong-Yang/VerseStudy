# Copyright Epic Games, Inc. All Rights Reserved.

using { /Verse.org }
using { /Verse.org/Native }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }

# 단순히 메시지를 프린트 하기 위한 컴포넌트
print_component<public> := class<final_super>(component):

    <#>
        간단한 멤버 상수 표현
    myNumber : int = 0
    myString : string = "Hello"

    <#> 
        간단한 멤버 변수 표현

    var MyMutableInt : int = 1
    var MyMutableString: string = "abc"

    OnBeginSimulation<override>():void =
        (super:)OnBeginSimulation()

        <#
        Print("Hello World!")
        Print("My number is : {myNumber}")
        Print("My string is : {myString}")
        myOwningEntDiagnostic := ToDiagnostic(Entity)
        myLocalConstant := 5
        Print(myOwningEntDiagnostic)
        Print("My local constant is : {myLocalConstant}")
        #>

        Print("MyMutableInt: {MyMutableInt}")
        Print("MyMutableString: {MyMutableString}")

        var MyLocalMutableVariable : float = 3.14
        Print("MyLocalMutableVariable: {MyLocalMutableVariable}")


