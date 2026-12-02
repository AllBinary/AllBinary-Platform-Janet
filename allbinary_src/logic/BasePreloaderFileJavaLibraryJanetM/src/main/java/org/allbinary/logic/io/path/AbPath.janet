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
# package org.allbinary.logic.io.path

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- FilePathData/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/io/file/FilePathData" "jm_getInstance" args))
(defn- FilePathUtil/jm_adjust [& args] (JR/call jfile "../../../../../org/allbinary/logic/io/file/FilePathUtil" "jm_adjust" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- StringValidationUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringValidationUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- AbPathData/jm_getInstance [& args] (JR/call jfile "./AbPathData" "jm_getInstance" args))
(defn- PathUtil/jm_getInstance [& args] (JR/call jfile "./PathUtil" "jm_getInstance" args))

# Java class AbPath
(var jproto nil)
(var jcell_NETWORK_SEP :jnone)
(var jstatic_NETWORK_SEP nil)
(var jsetstatic_NETWORK_SEP nil)
(var jnew_2 nil)
(var jm_createAbPath nil)
(var jm_init nil)
(var jm_getSchema nil)
(var jm_hasSchema nil)
(var jm_getPathFromPath nil)
(var jm_setName nil)
(var jm_getName nil)
(var jm_toString nil)
(var jm_toFileSystemString nil)
(var jm_getPath nil)
(var jm_setPath nil)

(set jstatic_NETWORK_SEP (fn jstatic_NETWORK_SEP []
  (when (= jcell_NETWORK_SEP :jnone) (set jcell_NETWORK_SEP ":/"))
  jcell_NETWORK_SEP))
(set jsetstatic_NETWORK_SEP (fn jsetstatic_NETWORK_SEP [value] (set jcell_NETWORK_SEP value)))

    
(set jm_createAbPath (fn jm_createAbPath []
    (label jreturn
        (try
            (do
            (var _EMPTY_STRING ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
            (return jreturn (jnew_2 _EMPTY_STRING _EMPTY_STRING)))
            ([_ex jfiber] (do (unless (and (table? _ex) (get _ex :jclass)) (propagate _ex jfiber))
            (error (JR/newException "RuntimeException"))))))))
    
(set jnew_2 (fn jnew_2 [_aPath _name]
    (var this (JR/constructorTable @{:jclass "AbPath" :jname "org.allbinary.logic.io.path.AbPath" :f_commonSeps nil :f_abPathData nil :f_abPathUtil nil :f_EMPTY_STRING nil :f_schema nil :f_path nil :f_nameP nil :f_hasSchemaP false :f_numberOfSeps 0} jproto))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_abPathData (AbPathData/jm_getInstance))
    (put this :f_abPathUtil (PathUtil/jm_getInstance))
    (put this :f_EMPTY_STRING ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_schema (this :f_EMPTY_STRING))
    (put this :f_path (this :f_EMPTY_STRING))
    (put this :f_nameP (this :f_EMPTY_STRING))
    (put this :f_hasSchemaP false)
    (put this :f_numberOfSeps 0)
        (var _stringValidationUtil (StringValidationUtil/jm_getInstance))
        (if (not (JR/invoke _stringValidationUtil :jm_isEmpty _aPath))
            (do
            (set (this :f_schema) (JR/invoke this :jm_getSchema _aPath))
            (set (this :f_nameP) _name)
            (set (this :f_path) (JR/invoke (this :f_abPathUtil) :jm_adjustEnd (JR/invoke (this :f_abPathUtil) :jm_adjust (JR/invoke this :jm_getPathFromPath _aPath)))))
            (do
            (JR/invoke this :jm_init)
            (if (not (JR/invoke _stringValidationUtil :jm_isEmpty _name))
                (do
                (set (this :f_nameP) _name)))))
    this))
    
(set jm_init (fn jm_init [this]
        (set (this :f_schema) (this :f_EMPTY_STRING))
        (JR/invoke this :jm_setPath ((this :f_abPathData) :f_SEPARATOR))
        (set (this :f_nameP) (this :f_EMPTY_STRING))))
    
(set jm_getSchema (fn jm_getSchema [this _aPath]
        (var _beginIndex (JR/indexOf _aPath ((this :f_commonSeps) :f_COLON)))
        (if (>= _beginIndex 0)
            (do
            (set (this :f_hasSchemaP) true)
            (break (JR/substring _aPath 0 _beginIndex))))
        (set (this :f_hasSchemaP) false)
        (break (this :f_EMPTY_STRING))))
    
(set jm_hasSchema (fn jm_hasSchema [this]
        (this :f_hasSchemaP)))
    
(set jm_getPathFromPath (fn jm_getPathFromPath [this _aPath]
        (var _filePathData (FilePathData/jm_getInstance))
        (var _tempPath _aPath)
        (if (not (JR/invoke this :jm_hasSchema))
            (do
            (set _tempPath (JR/invoke (this :f_abPathUtil) :jm_adjustStart _tempPath)))
            (do
            (var _beginIndex (JR/indexOf _tempPath ((this :f_commonSeps) :f_COLON)))
            (if (>= _beginIndex 0)
                (do
                (set _beginIndex (JR/i32 (+ _beginIndex 1)))
                (do
                    (while (or (= (get _tempPath _beginIndex) ((this :f_abPathData) :f_SEPARATORCHAR)) (= (get _tempPath _beginIndex) (_filePathData :f_SEPARATORCHAR)))
                        (do
                    (set _beginIndex (JR/i32 (+ _beginIndex 1)))
                    (set (this :f_numberOfSeps) (JR/i32 (+ (this :f_numberOfSeps) 1)))
                    (if (> (this :f_numberOfSeps) 2)
                        (do
                        (error (JR/newException "Exception" "Should Not Have More Than Two Seps")))))))
                (set _tempPath (JR/substring _tempPath _beginIndex (length _tempPath)))))))
        _tempPath))
    
(set jm_setName (fn jm_setName [this _name]
        (set (this :f_nameP) _name)))
    
(set jm_getName (fn jm_getName [this]
        (this :f_nameP)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (if (JR/invoke this :jm_hasSchema)
            (do
            (JR/invoke _stringBuffer :jm_append (this :f_schema))
            (JR/invoke _stringBuffer :jm_append (jstatic_NETWORK_SEP))))
        (JR/invoke _stringBuffer :jm_append (JR/invoke this :jm_getPath))
        (JR/invoke _stringBuffer :jm_append (this :f_nameP))
        (JR/invoke _stringBuffer :jm_toString)))
    
(set jm_toFileSystemString (fn jm_toFileSystemString [this]
        (if (JR/invoke this :jm_hasSchema)
            (do
            (var _filePathData (FilePathData/jm_getInstance))
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append (this :f_schema))
            (JR/invoke _stringBuffer :jm_append ((this :f_commonSeps) :f_COLON))
            (JR/invoke _stringBuffer :jm_append (_filePathData :f_PATH_START))
            (JR/invoke _stringBuffer :jm_append (FilePathUtil/jm_adjust (JR/invoke this :jm_getPath)))
            (JR/invoke _stringBuffer :jm_append (this :f_nameP))
            (break (JR/invoke _stringBuffer :jm_toString)))
            (do
            (break (string (FilePathUtil/jm_adjust (JR/invoke this :jm_getPath)) (this :f_nameP)))))))
    
(set jm_getPath (fn jm_getPath [this]
        (this :f_path)))
    
(set jm_setPath (fn jm_setPath [this _path]
        (set (this :f_path) _path)))

(set jproto @{:java-type "AbPath" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_getSchema jm_getSchema :types_jm_getSchema_1 ["Any" "String" ]  :jm_getSchema_1 jm_getSchema :jm_hasSchema jm_hasSchema :jm_hasSchema_0 jm_hasSchema :jm_getPathFromPath jm_getPathFromPath :types_jm_getPathFromPath_1 ["Any" "String" ]  :jm_getPathFromPath_1 jm_getPathFromPath :jm_setName jm_setName :types_jm_setName_1 ["Any" "String" ]  :jm_setName_1 jm_setName :jm_getName jm_getName :jm_getName_0 jm_getName :jm_toString jm_toString :jm_toString_0 jm_toString :jm_toFileSystemString jm_toFileSystemString :jm_toFileSystemString_0 jm_toFileSystemString :jm_getPath jm_getPath :jm_getPath_0 jm_getPath :jm_setPath jm_setPath :types_jm_setPath_1 ["Any" "String" ]  :jm_setPath_1 jm_setPath})


