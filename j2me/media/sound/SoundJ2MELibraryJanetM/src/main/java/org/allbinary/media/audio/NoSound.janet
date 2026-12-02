# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ./Sound :as Sound)
(defn- NoPlayer/jstatic_NO_PLAYER [& args] (JR/call jfile "./NoPlayer" "jstatic_NO_PLAYER" args))

# Java class NoSound
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NoSound" :jname "org.allbinary.media.audio.NoSound"} jproto))
        (JR/initReceiver this Sound/jproto Sound/jnew_1 ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (JR/invoke this :jm_setPlayerP (NoPlayer/jstatic_NO_PLAYER))
    this))

(set jproto (table/setproto @{:java-type "NoSound" :java-interfaces [] } Sound/jproto))


