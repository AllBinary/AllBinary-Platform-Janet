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
(import ../../../../java/io/File :as File)
(import ../../../../java/io/FileInputStream :as FileInputStream)
(import ../../../../java/io/FileNotFoundException :as FileNotFoundException)
(defn- AbFileNativeUtil/jm_get [& args] (JR/call jfile "../../../../org/allbinary/logic/io/file/AbFileNativeUtil" "jm_get" args))

# Java class AbFileInputStream
(var jproto nil)
(var jnew_1 nil)
(var jm_createFromAbFile nil)
(var jm_createFromFile nil)

    
(set jnew_1 (fn jnew_1 [_name]
    (var this (JR/constructorTable @{:jclass "AbFileInputStream" :jname "org.allbinary.logic.io.AbFileInputStream"} jproto))
        (JR/initReceiver this FileInputStream/jproto FileInputStream/jnew_1 _name)
    this))
    
(set jm_createFromAbFile (fn jm_createFromAbFile [_file]
        (jnew_1 (JR/invoke (AbFileNativeUtil/jm_get _file) :jm_getPath))))
    
(set jm_createFromFile (fn jm_createFromFile [_file]
        (jnew_1 (JR/invoke _file :jm_getPath))))

(set jproto (table/setproto @{:java-type "AbFileInputStream" :java-interfaces [] } FileInputStream/jproto))


