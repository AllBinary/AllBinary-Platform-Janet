#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.globals

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AbPathData/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/io/path/AbPathData" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- PATH_GLOBALS/jnew_0 [& args] (JR/call jfile "./PATH_GLOBALS" "jnew_0" args))
(defn- PATH_GLOBALS/jstatic_instance [& args] (JR/call jfile "./PATH_GLOBALS" "jstatic_instance" args))

# Java class PATH_GLOBALS
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "PATH_GLOBALS" :jname "org.allbinary.globals.PATH_GLOBALS" :f_DATA_PATH nil :f_INIT_PATH nil :f_VIEWS_PATH nil :f_LOG_PATH nil :f_BACKUP_PATH nil} jproto))
    
    
    
    
    
        (var _stringBuffer (StringMaker/jnew_0))
        (var _abPathData (AbPathData/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append "data")
        (JR/invoke _stringBuffer :jm_append (_abPathData :f_SEPARATOR))
        (set (this :f_DATA_PATH) (JR/invoke _stringBuffer :jm_toString))
        (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
        (JR/invoke _stringBuffer :jm_append (this :f_DATA_PATH))
        (JR/invoke _stringBuffer :jm_append ((CommonStrings/jm_getInstance) :f_INIT))
        (JR/invoke _stringBuffer :jm_append (_abPathData :f_SEPARATOR))
        (set (this :f_INIT_PATH) (JR/invoke _stringBuffer :jm_toString))
        (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
        (JR/invoke _stringBuffer :jm_append (this :f_DATA_PATH))
        (JR/invoke _stringBuffer :jm_append "log")
        (JR/invoke _stringBuffer :jm_append (_abPathData :f_SEPARATOR))
        (set (this :f_LOG_PATH) (JR/invoke _stringBuffer :jm_toString))
        (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
        (JR/invoke _stringBuffer :jm_append (this :f_DATA_PATH))
        (JR/invoke _stringBuffer :jm_append "backup")
        (JR/invoke _stringBuffer :jm_append (_abPathData :f_SEPARATOR))
        (set (this :f_BACKUP_PATH) (JR/invoke _stringBuffer :jm_toString))
        (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
        (JR/invoke _stringBuffer :jm_append (this :f_INIT_PATH))
        (JR/invoke _stringBuffer :jm_append "views")
        (JR/invoke _stringBuffer :jm_append (_abPathData :f_SEPARATOR))
        (set (this :f_VIEWS_PATH) (JR/invoke _stringBuffer :jm_toString))
    this))

(set jproto @{:java-type "PATH_GLOBALS" :java-interfaces [] })


