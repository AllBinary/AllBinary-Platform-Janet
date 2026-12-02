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

# Java class AbFileNativeUtil
(var jproto nil)
(var jnew_0 nil)
(var jm_get nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AbFileNativeUtil" :jname "org.allbinary.logic.io.file.AbFileNativeUtil"} jproto))
    this))

    
(set jm_get (fn jm_get [_file]
        (JR/invoke _file :jm_getFile)))

(set jproto @{:java-type "AbFileNativeUtil" :java-interfaces [] })


