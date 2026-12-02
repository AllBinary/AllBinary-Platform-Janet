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
# package org.allbinary

(import ../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- MultiPlayerGameFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../org/allbinary/game/configuration/feature/MultiPlayerGameFeatureFactory" "jm_getInstance" args))

# Java class PostGameCommandFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_addCommands nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "PostGameCommandFactory" :jname "org.allbinary.PostGameCommandFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_addCommands (fn jm_addCommands [this _canvas]
        (JR/invoke (MultiPlayerGameFeatureFactory/jm_getInstance) :jm_addCommands _canvas)))

(set jproto @{:java-type "PostGameCommandFactory" :java-interfaces [] :jm_addCommands jm_addCommands :types_jm_addCommands_1 ["Any" "Canvas" ]  :jm_addCommands_1 jm_addCommands})


