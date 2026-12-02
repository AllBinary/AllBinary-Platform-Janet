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
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- StringValidationUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringValidationUtil" "jm_getInstance" args))
(defn- AbPathData/jm_getInstance [& args] (JR/call jfile "./AbPathData" "jm_getInstance" args))
(defn- AbPath/jnew_2 [& args] (JR/call jfile "./AbPath" "jnew_2" args))
(defn- AbPath/jm_createAbPath [& args] (JR/call jfile "./AbPath" "jm_createAbPath" args))

#Used to correct user input for paths
# Java class PathUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getExtensionWithAbFilePath nil)
(var jm_getExtensionWithAbPath nil)
(var jm_getWithoutExtensionWithAbFilePath nil)
(var jm_getWithoutExtensionWithAbPath nil)
(var jm_getWithoutExtension nil)
(var jm_isValid nil)
(var jm_isValidStart nil)
(var jm_isValidEnd nil)
(var jm_adjustStart nil)
(var jm_adjustEnd nil)
(var jm_adjust nil)
(var jm_removeNameFromPath nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "PathUtil" :jname "org.allbinary.logic.io.path.PathUtil" :f_abPathData nil :f_filePathData nil} jproto))
    (put this :f_abPathData (AbPathData/jm_getInstance))
    (put this :f_filePathData (FilePathData/jm_getInstance))
    this))
    
(set jm_getExtensionWithAbFilePath (fn jm_getExtensionWithAbFilePath [this _abFilePath]
        (JR/invoke (this :f_abPathData) :jm_getExtension (JR/invoke _abFilePath :jm_toString))))
    
(set jm_getExtensionWithAbPath (fn jm_getExtensionWithAbPath [this _abPath]
        (JR/invoke (this :f_abPathData) :jm_getExtension (JR/invoke _abPath :jm_toString))))
    
(set jm_getWithoutExtensionWithAbFilePath (fn jm_getWithoutExtensionWithAbFilePath [this _abFilePath]
        (JR/invoke this :jm_getWithoutExtension (JR/invoke _abFilePath :jm_toString))))
    
(set jm_getWithoutExtensionWithAbPath (fn jm_getWithoutExtensionWithAbPath [this _abPath]
        (JR/invoke this :jm_getWithoutExtension (JR/invoke _abPath :jm_toString))))
    
(set jm_getWithoutExtension (fn jm_getWithoutExtension [this _filePath]
        (var _indexOfFileExtensionDelmiter (JR/invoke (this :f_abPathData) :jm_getExtensionIndex _filePath))
        (var _pathWithoutExtension _filePath)
        (if (>= _indexOfFileExtensionDelmiter 0)
            (do
            (set _pathWithoutExtension (JR/substring _filePath 0 _indexOfFileExtensionDelmiter))))
        _pathWithoutExtension))
    
(set jm_isValid (fn jm_isValid [this _path]
        (if (JR/invoke this :jm_isValidStart _path)
            (do
            (if (JR/invoke this :jm_isValidEnd _path)
                (do
                (break true)))))
        (break false)))
    
(set jm_isValidStart (fn jm_isValidStart [this _path]
        (if (or (= (get _path 0) ((this :f_abPathData) :f_SEPARATORCHAR)) (= (get _path 0) (get "." 0)))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_isValidEnd (fn jm_isValidEnd [this _path]
        (var _stringValidationUtil (StringValidationUtil/jm_getInstance))
        (if (JR/invoke _stringValidationUtil :jm_isEmpty _path)
            (do
            (break false)))
        (if (= (get _path (JR/i32 (- (length _path) 1))) ((this :f_abPathData) :f_SEPARATORCHAR))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_adjustStart (fn jm_adjustStart [this _path]
    (var _path _path)
        (if (not (JR/invoke this :jm_isValidStart _path))
            (do
            (set _path (string ((this :f_abPathData) :f_SEPARATOR) _path))))
        _path))
    
(set jm_adjustEnd (fn jm_adjustEnd [this _path]
    (var _path _path)
        (if (not (JR/invoke this :jm_isValidEnd _path))
            (do
            (set _path (string _path ((this :f_abPathData) :f_SEPARATOR)))))
        _path))
    
(set jm_adjust (fn jm_adjust [this _path]
    (var _path _path)
        (var _stringValidationUtil (StringValidationUtil/jm_getInstance))
        (if (JR/invoke _stringValidationUtil :jm_isEmpty _path)
            (do
            (break ((this :f_abPathData) :f_SEPARATOR))))
        (if (>= (JR/indexOf _path "\\") 0)
            (do
            (set _path (JR/replace _path (get "\\" 0) ((this :f_abPathData) :f_SEPARATORCHAR)))))
        (break _path)))
    
(set jm_removeNameFromPath (fn jm_removeNameFromPath [this _path]
        (var _endIndex (JR/lastIndexOf _path ((this :f_abPathData) :f_SEPARATOR)))
        (if (< _endIndex 0)
            (do
            (set _endIndex (JR/lastIndexOf _path ((this :f_filePathData) :f_SEPARATORCHAR)))))
        (if (< _endIndex 0)
            (do
            (break (AbPath/jm_createAbPath))))
        (if (= (length _path) (JR/i32 (+ _endIndex 1)))
            (do
            (break (JR/invoke this :jm_removeNameFromPath (JR/substring _path 0 (JR/i32 (- _endIndex 1))))))
            (do
            (var _pathWithoutName (JR/substring _path 0 _endIndex))
            (break (AbPath/jnew_2 _pathWithoutName ((StringUtil/jm_getInstance) :f_EMPTY_STRING)))))))

(set jproto @{:java-type "PathUtil" :java-interfaces [] :jm_getExtensionWithAbFilePath jm_getExtensionWithAbFilePath :types_jm_getExtensionWithAbFilePath_1 ["Any" "AbFilePath" ]  :jm_getExtensionWithAbFilePath_1 jm_getExtensionWithAbFilePath :jm_getExtensionWithAbPath jm_getExtensionWithAbPath :types_jm_getExtensionWithAbPath_1 ["Any" "AbPath" ]  :jm_getExtensionWithAbPath_1 jm_getExtensionWithAbPath :jm_getWithoutExtensionWithAbFilePath jm_getWithoutExtensionWithAbFilePath :types_jm_getWithoutExtensionWithAbFilePath_1 ["Any" "AbFilePath" ]  :jm_getWithoutExtensionWithAbFilePath_1 jm_getWithoutExtensionWithAbFilePath :jm_getWithoutExtensionWithAbPath jm_getWithoutExtensionWithAbPath :types_jm_getWithoutExtensionWithAbPath_1 ["Any" "AbPath" ]  :jm_getWithoutExtensionWithAbPath_1 jm_getWithoutExtensionWithAbPath :jm_getWithoutExtension jm_getWithoutExtension :types_jm_getWithoutExtension_1 ["Any" "String" ]  :jm_getWithoutExtension_1 jm_getWithoutExtension :jm_isValid jm_isValid :types_jm_isValid_1 ["Any" "String" ]  :jm_isValid_1 jm_isValid :jm_isValidStart jm_isValidStart :types_jm_isValidStart_1 ["Any" "String" ]  :jm_isValidStart_1 jm_isValidStart :jm_isValidEnd jm_isValidEnd :types_jm_isValidEnd_1 ["Any" "String" ]  :jm_isValidEnd_1 jm_isValidEnd :jm_adjustStart jm_adjustStart :types_jm_adjustStart_1 ["Any" "String" ]  :jm_adjustStart_1 jm_adjustStart :jm_adjustEnd jm_adjustEnd :types_jm_adjustEnd_1 ["Any" "String" ]  :jm_adjustEnd_1 jm_adjustEnd :jm_adjust jm_adjust :types_jm_adjust_1 ["Any" "String" ]  :jm_adjust_1 jm_adjust :jm_removeNameFromPath jm_removeNameFromPath :types_jm_removeNameFromPath_1 ["Any" "String" ]  :jm_removeNameFromPath_1 jm_removeNameFromPath})


