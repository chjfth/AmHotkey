/*
2026.12.29 Created by Jimm Chen. 
	The APIs here makes AHK user easily build a menu; each menu item will paste
	a piece of predefined text into wherever the keyboard caret is.
	
	This should be very convenient for users working heavily on command line windows.
	No need to remember long command lines, just bring up the menu and pick one .

APIs:
* MenuPasteText_Add
* MenuPasteText_Popup

[2026-12-29] First used by cmdconsole.ahk cmdconsole_InitMenus().

*/

MenuPasteText_Add(menuroot, menu_itemtext, text_to_paste)
{
	; text_to_paste: 
	; * may be a string, each line separated by `n 
	; * or an array of strings, then after sending each line, a `n will be appended.

	headstr := "Select what to paste"

	dev_MenuCreate(menuroot)
	
	dev_Menu_UseErrorLevel(menuroot, true)
	dev_MenuItem_Enable(menuroot, headstr, false)
	if(ErrorLevel)
	{
		; This menuroot has NOT been initialized, now initialize it once.
		dev_MenuAddItem(menuroot, headstr, "dev_nop")
		dev_MenuItem_Enable(menuroot, headstr, false)
		dev_MenuAddSepLine(menuroot)
	}

	fnobj := Func("dev_PasteTextViaClipboard").Bind(text_to_paste)
	
	dev_MenuAddItem(menuroot, menu_itemtext, fnobj)
}


MenuPasteText_Popup(menuroot)
{
	dev_MenuShow(menuroot)
}

