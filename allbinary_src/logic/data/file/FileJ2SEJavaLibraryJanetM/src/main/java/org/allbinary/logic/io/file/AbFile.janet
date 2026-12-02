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
# package org.allbinary.logic.io.file

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../java/io/File :as File)
(import ../../../../../java/io/FileFilter :as FileFilter)
(import ../../../../../java/io/FilenameFilter :as FilenameFilter)
(import ../../../../../java/io/IOException :as IOException)
(import ../../../../../java/net/URI :as URI)
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- AbPath/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/logic/io/path/AbPath" "jnew_2" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class AbFile
(var jproto nil)
(var jcell_NULL_FILE :jnone)
(var jstatic_NULL_FILE nil)
(var jsetstatic_NULL_FILE nil)
(var jnew_1 nil)
(var jm_createAbFileWithChild nil)
(var jm_createAbFile nil)
(var jm_createAbFilePathAndName nil)
(var jm_createAbFileFromAbPath nil)
(var jm_createAbFileFromRawPath nil)
(var jm_getFile nil)
(var jm_getName nil)
(var jm_getParent nil)
(var jm_getParentFile nil)
(var jm_getPath nil)
(var jm_isAbsolute nil)
(var jm_getAbsolutePath nil)
(var jm_getAbsoluteFile nil)
(var jm_getCanonicalPath nil)
(var jm_getCanonicalFile nil)
(var jm_toURI nil)
(var jm_canRead nil)
(var jm_canWrite nil)
(var jm_exists nil)
(var jm_isDirectory nil)
(var jm_isFile nil)
(var jm_isHidden nil)
(var jm_lastModified nil)
(var jm_length nil)
(var jm_createNewFile nil)
(var jm_delete nil)
(var jm_deleteOnExit nil)
(var jm_list nil)
(var jm_listWithFilter nil)
(var jm_listFiles nil)
(var jm_listFilesFileNameFilter nil)
(var jm_listFilesFileFilter nil)
(var jm_mkdir nil)
(var jm_mkdirs nil)
(var jm_renameTo nil)
(var jm_setLastModified nil)
(var jm_setReadOnly nil)
(var jm_setWritable_2 nil)
(var jm_setWritable_1 nil)
(var jm_setReadable_2 nil)
(var jm_setReadable_1 nil)
(var jm_setExecutable_2 nil)
(var jm_setExecutable_1 nil)
(var jm_canExecute nil)
(var jm_getTotalSpace nil)
(var jm_getFreeSpace nil)
(var jm_getUsableSpace nil)
(var jm_compareTo nil)
(var jm_equals nil)
(var jm_hashCode nil)
(var jm_toString nil)

(set jstatic_NULL_FILE (fn jstatic_NULL_FILE []
  (when (= jcell_NULL_FILE :jnone) (set jcell_NULL_FILE (jm_createAbFileFromRawPath ((StringUtil/jm_getInstance) :f_EMPTY_STRING))))
  jcell_NULL_FILE))
(set jsetstatic_NULL_FILE (fn jsetstatic_NULL_FILE [value] (set jcell_NULL_FILE value)))

    
(set jm_createAbFileWithChild (fn jm_createAbFileWithChild [_file _childPathName]
        (jnew_1 (File/jnew_2 (JR/invoke _file :jm_getFile) _childPathName))))
    
(set jm_createAbFile (fn jm_createAbFile [_filePath]
        (jnew_1 (File/jnew_1 (JR/invoke (AbPath/jnew_2 _filePath ((StringUtil/jm_getInstance) :f_EMPTY_STRING)) :jm_toFileSystemString)))))
    
(set jm_createAbFilePathAndName (fn jm_createAbFilePathAndName [_filePath _fileName]
        (jnew_1 (File/jnew_2 (JR/invoke (AbPath/jnew_2 _filePath ((StringUtil/jm_getInstance) :f_EMPTY_STRING)) :jm_toFileSystemString) _fileName))))
    
(set jm_createAbFileFromAbPath (fn jm_createAbFileFromAbPath [_abPath]
        (jnew_1 (File/jnew_1 (JR/invoke _abPath :jm_toFileSystemString)))))
    
(set jm_createAbFileFromRawPath (fn jm_createAbFileFromRawPath [_filePath]
        (jnew_1 (File/jnew_1 _filePath))))
    
(set jnew_1 (fn jnew_1 [_file]
    (var this (JR/constructorTable @{:jclass "AbFile" :jname "org.allbinary.logic.io.file.AbFile" :f_file nil} jproto))
    
        (set (this :f_file) _file)
    this))
    
(set jm_getFile (fn jm_getFile [this]
        (this :f_file)))
    
(set jm_getName (fn jm_getName [this]
        (JR/invoke (this :f_file) :jm_getName)))
    
(set jm_getParent (fn jm_getParent [this]
        (JR/invoke (this :f_file) :jm_getParent)))
    
(set jm_getParentFile (fn jm_getParentFile [this]
        (JR/invoke (this :f_file) :jm_getParentFile)))
    
(set jm_getPath (fn jm_getPath [this]
        (JR/invoke (this :f_file) :jm_getPath)))
    
(set jm_isAbsolute (fn jm_isAbsolute [this]
        (JR/invoke (this :f_file) :jm_isAbsolute)))
    
(set jm_getAbsolutePath (fn jm_getAbsolutePath [this]
        (JR/invoke (this :f_file) :jm_getAbsolutePath)))
    
(set jm_getAbsoluteFile (fn jm_getAbsoluteFile [this]
        (JR/invoke (this :f_file) :jm_getAbsoluteFile)))
    
(set jm_getCanonicalPath (fn jm_getCanonicalPath [this]
        (JR/invoke (this :f_file) :jm_getCanonicalPath)))
    
(set jm_getCanonicalFile (fn jm_getCanonicalFile [this]
        (JR/invoke (this :f_file) :jm_getCanonicalFile)))
    
(set jm_toURI (fn jm_toURI [this]
        (JR/invoke (this :f_file) :jm_toURI)))
    
(set jm_canRead (fn jm_canRead [this]
        (JR/invoke (this :f_file) :jm_canRead)))
    
(set jm_canWrite (fn jm_canWrite [this]
        (JR/invoke (this :f_file) :jm_canWrite)))
    
(set jm_exists (fn jm_exists [this]
        (JR/invoke (this :f_file) :jm_exists)))
    
(set jm_isDirectory (fn jm_isDirectory [this]
        (JR/invoke (this :f_file) :jm_isDirectory)))
    
(set jm_isFile (fn jm_isFile [this]
        (JR/invoke (this :f_file) :jm_isFile)))
    
(set jm_isHidden (fn jm_isHidden [this]
        (JR/invoke (this :f_file) :jm_isHidden)))
    
(set jm_lastModified (fn jm_lastModified [this]
        (JR/invoke (this :f_file) :jm_lastModified)))
    
(set jm_length (fn jm_length [this]
        (JR/invoke (this :f_file) :jm_length)))
    
(set jm_createNewFile (fn jm_createNewFile [this]
        (JR/invoke (this :f_file) :jm_createNewFile)))
    
(set jm_delete (fn jm_delete [this]
        (JR/invoke (this :f_file) :jm_delete)))
    
(set jm_deleteOnExit (fn jm_deleteOnExit [this]
        (JR/invoke (this :f_file) :jm_deleteOnExit)))
    
(set jm_list (fn jm_list [this]
        (JR/invoke (this :f_file) :jm_list)))
    
(set jm_listWithFilter (fn jm_listWithFilter [this _filter]
        (JR/invoke (this :f_file) :jm_list _filter)))
    
(set jm_listFiles (fn jm_listFiles [this]
        (JR/invoke (this :f_file) :jm_listFiles)))
    
(set jm_listFilesFileNameFilter (fn jm_listFilesFileNameFilter [this _filter]
        (JR/invoke (this :f_file) :jm_listFiles _filter)))
    
(set jm_listFilesFileFilter (fn jm_listFilesFileFilter [this _filter]
        (JR/invoke (this :f_file) :jm_listFiles _filter)))
    
(set jm_mkdir (fn jm_mkdir [this]
        (JR/invoke (this :f_file) :jm_mkdir)))
    
(set jm_mkdirs (fn jm_mkdirs [this]
        (JR/invoke (this :f_file) :jm_mkdirs)))
    
(set jm_renameTo (fn jm_renameTo [this _dest]
        (JR/invoke (this :f_file) :jm_renameTo (JR/invoke _dest :jm_getFile))))
    
(set jm_setLastModified (fn jm_setLastModified [this _time]
        (JR/invoke (this :f_file) :jm_setLastModified _time)))
    
(set jm_setReadOnly (fn jm_setReadOnly [this]
        (JR/invoke (this :f_file) :jm_setReadOnly)))
    
(set jm_setWritable_2 (fn jm_setWritable_2 [this _writable _ownerOnly]
        (JR/invoke (this :f_file) :jm_setExecutable _writable _ownerOnly)))
    
(set jm_setWritable_1 (fn jm_setWritable_1 [this _writable]
        (JR/invoke (this :f_file) :jm_setWritable _writable)))
    
(set jm_setReadable_2 (fn jm_setReadable_2 [this _readable _ownerOnly]
        (JR/invoke (this :f_file) :jm_setReadable _readable _ownerOnly)))
    
(set jm_setReadable_1 (fn jm_setReadable_1 [this _readable]
        (JR/invoke (this :f_file) :jm_setReadable _readable)))
    
(set jm_setExecutable_2 (fn jm_setExecutable_2 [this _executable _ownerOnly]
        (JR/invoke (this :f_file) :jm_setExecutable _executable _ownerOnly)))
    
(set jm_setExecutable_1 (fn jm_setExecutable_1 [this _executable]
        (JR/invoke (this :f_file) :jm_setExecutable _executable)))
    
(set jm_canExecute (fn jm_canExecute [this]
        (JR/invoke (this :f_file) :jm_canExecute)))
    
(set jm_getTotalSpace (fn jm_getTotalSpace [this]
        (JR/invoke (this :f_file) :jm_getTotalSpace)))
    
(set jm_getFreeSpace (fn jm_getFreeSpace [this]
        (JR/invoke (this :f_file) :jm_getFreeSpace)))
    
(set jm_getUsableSpace (fn jm_getUsableSpace [this]
        (JR/invoke (this :f_file) :jm_getUsableSpace)))
    
(set jm_compareTo (fn jm_compareTo [this _pathname]
        (JR/invoke (this :f_file) :jm_compareTo _pathname)))
    
(set jm_equals (fn jm_equals [this _obj]
        (JR/invoke (TsUtil/jm_getInstance) :jm_equalsNotstring (this :f_file) _obj)))
    
(set jm_hashCode (fn jm_hashCode [this]
        (JR/invoke (this :f_file) :jm_hashCode)))
    
(set jm_toString (fn jm_toString [this]
        (JR/invoke (this :f_file) :jm_toString)))

(set jproto @{:java-type "AbFile" :java-interfaces ["AbFileInterface" ] :jm_getFile jm_getFile :jm_getFile_0 jm_getFile :jm_getName jm_getName :jm_getName_0 jm_getName :jm_getParent jm_getParent :jm_getParent_0 jm_getParent :jm_getParentFile jm_getParentFile :jm_getParentFile_0 jm_getParentFile :jm_getPath jm_getPath :jm_getPath_0 jm_getPath :jm_isAbsolute jm_isAbsolute :jm_isAbsolute_0 jm_isAbsolute :jm_getAbsolutePath jm_getAbsolutePath :jm_getAbsolutePath_0 jm_getAbsolutePath :jm_getAbsoluteFile jm_getAbsoluteFile :jm_getAbsoluteFile_0 jm_getAbsoluteFile :jm_getCanonicalPath jm_getCanonicalPath :jm_getCanonicalPath_0 jm_getCanonicalPath :jm_getCanonicalFile jm_getCanonicalFile :jm_getCanonicalFile_0 jm_getCanonicalFile :jm_toURI jm_toURI :jm_toURI_0 jm_toURI :jm_canRead jm_canRead :jm_canRead_0 jm_canRead :jm_canWrite jm_canWrite :jm_canWrite_0 jm_canWrite :jm_exists jm_exists :jm_exists_0 jm_exists :jm_isDirectory jm_isDirectory :jm_isDirectory_0 jm_isDirectory :jm_isFile jm_isFile :jm_isFile_0 jm_isFile :jm_isHidden jm_isHidden :jm_isHidden_0 jm_isHidden :jm_lastModified jm_lastModified :jm_lastModified_0 jm_lastModified :jm_length jm_length :jm_length_0 jm_length :jm_createNewFile jm_createNewFile :jm_createNewFile_0 jm_createNewFile :jm_delete jm_delete :jm_delete_0 jm_delete :jm_deleteOnExit jm_deleteOnExit :jm_deleteOnExit_0 jm_deleteOnExit :jm_list jm_list :jm_list_0 jm_list :jm_listWithFilter jm_listWithFilter :types_jm_listWithFilter_1 ["Any" "FilenameFilter" ]  :jm_listWithFilter_1 jm_listWithFilter :jm_listFiles jm_listFiles :jm_listFiles_0 jm_listFiles :jm_listFilesFileNameFilter jm_listFilesFileNameFilter :types_jm_listFilesFileNameFilter_1 ["Any" "FilenameFilter" ]  :jm_listFilesFileNameFilter_1 jm_listFilesFileNameFilter :jm_listFilesFileFilter jm_listFilesFileFilter :types_jm_listFilesFileFilter_1 ["Any" "FileFilter" ]  :jm_listFilesFileFilter_1 jm_listFilesFileFilter :jm_mkdir jm_mkdir :jm_mkdir_0 jm_mkdir :jm_mkdirs jm_mkdirs :jm_mkdirs_0 jm_mkdirs :jm_renameTo jm_renameTo :types_jm_renameTo_1 ["Any" "AbFile" ]  :jm_renameTo_1 jm_renameTo :jm_setLastModified jm_setLastModified :jm_setLastModified_1 jm_setLastModified :jm_setReadOnly jm_setReadOnly :jm_setReadOnly_0 jm_setReadOnly :jm_setWritable_2 jm_setWritable_2 :jm_setWritable_1 jm_setWritable_1 :jm_setReadable_2 jm_setReadable_2 :jm_setReadable_1 jm_setReadable_1 :jm_setExecutable_2 jm_setExecutable_2 :jm_setExecutable_1 jm_setExecutable_1 :jm_canExecute jm_canExecute :jm_canExecute_0 jm_canExecute :jm_getTotalSpace jm_getTotalSpace :jm_getTotalSpace_0 jm_getTotalSpace :jm_getFreeSpace jm_getFreeSpace :jm_getFreeSpace_0 jm_getFreeSpace :jm_getUsableSpace jm_getUsableSpace :jm_getUsableSpace_0 jm_getUsableSpace :jm_compareTo jm_compareTo :types_jm_compareTo_1 ["Any" "File" ]  :jm_compareTo_1 jm_compareTo :jm_equals jm_equals :types_jm_equals_1 ["Any" "Any" ]  :jm_equals_1 jm_equals :jm_hashCode jm_hashCode :jm_hashCode_0 jm_hashCode :jm_toString jm_toString :jm_toString_0 jm_toString})


