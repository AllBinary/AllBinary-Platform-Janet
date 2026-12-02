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
# package org.allbinary.midlet

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AllBinaryMidlet/jm_getNullInstance [& args] (JR/call jfile "./AllBinaryMidlet" "jm_getNullInstance" args))

# Java class MidletFactoryInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "MidletFactoryInterface" :jname "org.allbinary.midlet.MidletFactoryInterface"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this]
        (AllBinaryMidlet/jm_getNullInstance)))

(set jproto @{:java-type "MidletFactoryInterface" :java-interfaces [] :jm_getInstance jm_getInstance :jm_getInstance_0 jm_getInstance})


