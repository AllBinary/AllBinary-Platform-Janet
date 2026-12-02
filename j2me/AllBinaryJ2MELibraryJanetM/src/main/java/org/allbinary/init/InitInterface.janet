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
# package org.allbinary.init

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class InitInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "InitInterface" :jname "org.allbinary.init.InitInterface"} jproto))
    this))

    
(set jm_init (fn jm_init [this]
    (error (JR/newException "AbstractMethodError" "init"))))

(set jproto @{:java-type "InitInterface" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init})


