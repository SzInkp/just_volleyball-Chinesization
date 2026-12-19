extends Node
var words={}
var nodes={}
var cn=SystemFont.new()
var timer=0.0
var hits={}
var log_file
func _init():
 process_mode=Node.PROCESS_MODE_ALWAYS
 var dir=OS.get_executable_path().get_base_dir()
 log_file=FileAccess.open(dir+"/zh.log",FileAccess.WRITE)
 cn.font_names=PackedStringArray(["Microsoft YaHei UI","Microsoft YaHei","SimHei"])
 cn.font_weight=600
 for line in FileAccess.get_file_as_string(dir+"/zh.txt").replace("\ufeff","").split("\n",false):
  var p=line.strip_edges().split("=",true,1)
  if p.size()==2: words[p[0].to_lower()]=p[1]
 report("Loaded "+str(words.size()))
func report(s):
 if log_file:
  log_file.store_line(s)
  log_file.flush()
func _ready():
 get_tree().node_added.connect(track)
 get_tree().node_removed.connect(untrack)
 for n in get_tree().root.find_children("*","Control",true,false): track(n)
 report("Ready")
func track(n):
 if n is Label or n is Button or n is RichTextLabel:
  nodes[n]=true
  timer=0
func untrack(n):
 nodes.erase(n)
func _process(dt):
 timer-=dt
 if timer>0: return
 timer=0.18
 for n in nodes.keys():
  if not is_instance_valid(n) or not n.is_visible_in_tree(): continue
  var src:String=n.text
  if src.is_empty() or src.length()>180: continue
  var key=src.strip_edges().to_lower()
  if not words.has(key): continue
  if n is Label and n.label_settings:
   var style=n.label_settings.duplicate()
   style.font=cn
   n.label_settings=style
  elif n is RichTextLabel:
   n.add_theme_font_override("normal_font",cn)
  else:
   n.add_theme_font_override("font",cn)
  n.text=src.replace(src.strip_edges(),words[key])
  if not hits.has(key):
   hits[key]=true
   report(key+" => "+n.text)
