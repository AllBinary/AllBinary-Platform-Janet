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
# package org.allbinary.view

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- StaticViewPosition/jnew_3 [& args] (JR/call jfile "./StaticViewPosition" "jnew_3" args))

# Java class CenterStaticViewPositionFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "CenterStaticViewPositionFactory" :jname "org.allbinary.view.CenterStaticViewPositionFactory"} jproto))
    this))
    
(set jm_getInstance (fn jm_getInstance [this _z]
        (var _displayInfoSingleton (DisplayInfoSingleton/jm_getInstance))
        (StaticViewPosition/jnew_3 (brshift (JR/invoke _displayInfoSingleton :jm_getLastWidth) 1) (brshift (JR/invoke _displayInfoSingleton :jm_getLastHeight) 1) _z)))

(set jproto @{:java-type "CenterStaticViewPositionFactory" :java-interfaces [] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance})


