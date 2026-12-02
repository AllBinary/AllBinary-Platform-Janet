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
# package org.allbinary.logic.io

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/io/BufferedWriter :as BufferedWriter)
(import ../../../../java/io/FileWriter :as FileWriter)
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- AbFile/jm_createAbFile [& args] (JR/call jfile "../../../../org/allbinary/logic/io/file/AbFile" "jm_createAbFile" args))
(defn- AbFileNativeUtil/jm_get [& args] (JR/call jfile "../../../../org/allbinary/logic/io/file/AbFileNativeUtil" "jm_get" args))
(defn- AbPathData/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/io/path/AbPathData" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))

# Java class BufferedWriterUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_overwrite_2 nil)
(var jm_overwrite_2 nil)
(var jm_write nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "BufferedWriterUtil" :jname "org.allbinary.logic.io.BufferedWriterUtil" :f_logUtil nil :f_commonStrings nil :f_commonLabels nil :f_REMOVING_OLD nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_commonLabels (CommonLabels/jm_getInstance))
    (put this :f_REMOVING_OLD "Remove old for overwriting: ")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_overwrite_2 (JR/overload jm_overwrite_2 ["Any" "String" "String" ] (fn  [this _path _data]
        (var _abFile (AbFile/jm_createAbFile _path))
        (if (JR/invoke _abFile :jm_exists)
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_REMOVING_OLD) _path) this ((this :f_commonStrings) :f_CREATE))
            (JR/invoke _abFile :jm_delete))
            (do
            (var _name (JR/invoke (AbPathData/jm_getInstance) :jm_removeNameFromPath _path))
            (var _abFileDirectory (AbFile/jm_createAbFile _name))
            (if (JR/invoke _abFileDirectory :jm_exists)
                (do
                nil)
                (do
                (var _stringBuilder (StringMaker/jnew_0))
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringBuilder :jm_append ((this :f_commonStrings) :f_CREATE)) :jm_append ((this :f_commonLabels) :f_COLON_SEP)) :jm_append _name) :jm_toString) this ((this :f_commonStrings) :f_CREATE))
                (var _result (JR/invoke _abFileDirectory :jm_mkdirs))
                (JR/invoke _stringBuilder :jm_delete 0 (JR/invoke _stringBuilder :jm_length))
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringBuilder :jm_append ((this :f_commonLabels) :f_RESULT_)) :jm_appendboolean _result) :jm_toString) this ((this :f_commonStrings) :f_CREATE))))))
        (JR/invoke this :jm_write _abFile _data))))
    
(set jm_overwrite_2 (JR/overload jm_overwrite_2 ["Any" "AbFile" "String" ] (fn  [this _abFile _data]
        (if (JR/invoke _abFile :jm_exists)
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_REMOVING_OLD) (JR/invoke _abFile :jm_getPath)) this ((this :f_commonStrings) :f_CREATE))
            (JR/invoke _abFile :jm_delete))
            (do
            (var _name (JR/invoke (AbPathData/jm_getInstance) :jm_removeNameFromPath (JR/invoke _abFile :jm_getAbsolutePath)))
            (var _abFileDirectory (AbFile/jm_createAbFile _name))
            (if (JR/invoke _abFileDirectory :jm_exists)
                (do
                nil)
                (do
                (var _stringBuilder (StringMaker/jnew_0))
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringBuilder :jm_append ((this :f_commonStrings) :f_CREATE)) :jm_append ((this :f_commonLabels) :f_COLON_SEP)) :jm_append _name) :jm_toString) this ((this :f_commonStrings) :f_CREATE))
                (var _result (JR/invoke _abFileDirectory :jm_mkdirs))
                (JR/invoke _stringBuilder :jm_delete 0 (JR/invoke _stringBuilder :jm_length))
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringBuilder :jm_append ((this :f_commonLabels) :f_RESULT_)) :jm_appendboolean _result) :jm_toString) this ((this :f_commonStrings) :f_CREATE))))))
        (JR/invoke this :jm_write _abFile _data))))
    
(set jm_write (fn jm_write [this _abFile _data]
        (var _fileOut (BufferedWriter/jnew_1 (FileWriter/jnew_1 (AbFileNativeUtil/jm_get _abFile))))
        (JR/invoke _fileOut :jm_write _data 0 (length _data))
        (JR/invoke _fileOut :jm_newLine)
        (JR/invoke _fileOut :jm_flush)))

(set jproto @{:java-type "BufferedWriterUtil" :java-interfaces [] :jm_overwrite_2 jm_overwrite_2 :jm_overwrite_2 jm_overwrite_2 :jm_write jm_write :types_jm_write_2 ["Any" "AbFile" "String" ]  :jm_write_2 jm_write})


