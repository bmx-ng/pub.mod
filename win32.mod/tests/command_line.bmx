SuperStrict
Framework BRL.StandardIO
Import Pub.Win32

Function CheckArguments(commandLine:Short Ptr, expected:String[])
	Local count:Int = -1
	Local argv:Short Ptr Ptr = CommandLineToArgvW(commandLine, Varptr count)
	If Not argv Then Throw "CommandLineToArgvW failed"
	Try
		If count <> expected.Length Then Throw "Unexpected argument count " + count
		For Local i:Int = 0 Until count
			If String.FromWString(argv[i]) <> expected[i] Then Throw "Argument mismatch at index " + i
		Next
	Finally
		If LocalFree(Byte Ptr(argv)) Then Throw "LocalFree failed"
	End Try
End Function

Local current:Short Ptr = GetCommandLineW()
If Not current Then Throw "GetCommandLineW failed"
CheckArguments(current, AppArgs)

' Exercise Unicode and quoting even when the test is launched with no arguments.
Local line:String = "~qC:\тест 目录\новый 1.exe~q plain ~qРусский файл.txt~q ~q~q 東京 ~q🍎 🚀~q ~qC:\two words\\~q"
Local wide:Short Ptr = line.ToWString()
Try
	CheckArguments(wide, ["C:\тест 目录\новый 1.exe", "plain", "Русский файл.txt", "", "東京", "🍎 🚀", "C:\two words\"])
Finally
	MemFree(wide)
End Try

Print "Pub.Win32 command line passed"
