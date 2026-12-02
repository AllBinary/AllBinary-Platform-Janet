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
# package org.allbinary.media.audio

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./Sound :as Sound)
(defn- PlayerComposite/jnew_2 [& args] (JR/call jfile "./PlayerComposite" "jnew_2" args))
(defn- AllBinaryMediaManager/jm_createPlayer [& args] (JR/call jfile "./AllBinaryMediaManager" "jm_createPlayer" args))

# Java class CompositeSound
(var jproto nil)
(var jnew_1 nil)
(var jm_init nil)

    
(set jnew_1 (fn jnew_1 [_resource]
    (var this (JR/constructorTable @{:jclass "CompositeSound" :jname "org.allbinary.media.audio.CompositeSound"} jproto))
        (JR/initReceiver this Sound/jproto Sound/jnew_1 _resource)
    this))
    
(set jm_init (fn jm_init [this]
        (JR/invoke this :jm_setPlayerP (PlayerComposite/jnew_2 (AllBinaryMediaManager/jm_createPlayer (JR/invoke this :jm_getResource)) 570))))

(set jproto (table/setproto @{:java-type "CompositeSound" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init} Sound/jproto))


