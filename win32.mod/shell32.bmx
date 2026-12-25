Strict

Extern "Win32"
	' Free the entire argument list with one LocalFree call.
	Function CommandLineToArgvW:Short Ptr Ptr(lpCmdLine:Short Ptr, pNumArgs:Int Ptr)="LPWSTR* CommandLineToArgvW(LPCWSTR,int*)!"
End Extern

Extern
	Function ExtractIconA:Byte Ptr(hInst:Byte Ptr, lpszExeFileName$z, iconIndex:Int)="HICON ExtractIconA(HINSTANCE , LPCSTR , UINT )!"
	Function ExtractIconW:Byte Ptr(hInst:Byte Ptr, lpszExeFileName$w, iconIndex:Int)="HICON ExtractIconW(HINSTANCE , LPCWSTR , UINT )!"
End Extern	
