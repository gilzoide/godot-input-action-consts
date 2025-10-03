@tool
extends EditorPlugin


const MENU_ITEM_NAME = "Generate Input Action Consts"
const INPUT_ACTION_NAMES_SCRIPT_PATH = "res://input_action_names.gd"


func _enter_tree():
	add_tool_menu_item(MENU_ITEM_NAME, _generate_input_action_consts)


func _exit_tree():
	remove_tool_menu_item(MENU_ITEM_NAME)


static func _generate_input_action_consts():
	var code = [
		"class_name InputActionNames",
		"",
		"",
	]
	var non_identifier_char_re = RegEx.create_from_string(r"[^\w\d_]")
	for action_name in InputMap.get_actions():
		code.append(str("const ", non_identifier_char_re.sub(action_name, "_", true), " = &\"", action_name, "\""))
	code.append("")
	
	var f = FileAccess.open(INPUT_ACTION_NAMES_SCRIPT_PATH, FileAccess.WRITE)
	if f:
		f.store_string("\n".join(code))
		f.close()
		EditorInterface.get_resource_filesystem().scan()
		print("[InputActionConsts] Generated ", INPUT_ACTION_NAMES_SCRIPT_PATH)
	else:
		printerr(FileAccess.get_open_error())
