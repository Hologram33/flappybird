class_name saveData extends Resource

@export var best_score: int #can be edited from everywhere

#default save file path
const SAVEFILE:String = "user://SAVEFILE.tres"

#saves the current state of this object to the save file.
func save() -> void:
	ResourceSaver.save(self, SAVEFILE)

#load or create the save file
static func load_or_create() -> saveData:
	var res:saveData #variable to hold the loaded or newly created save data
	
	if FileAccess.file_exists(SAVEFILE):
		res = load(SAVEFILE) as saveData #load saved data
	else:
		res = saveData.new() #create new save data
	return res  #return the loaded or new save data
