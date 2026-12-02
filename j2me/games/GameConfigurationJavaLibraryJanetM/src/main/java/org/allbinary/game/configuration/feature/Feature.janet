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
# package org.allbinary.game.configuration.feature

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ChangedGameFeatureListener/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))

# Java class Feature
(var jproto nil)
(var jcell_hashtable :jnone)
(var jstatic_hashtable nil)
(var jsetstatic_hashtable nil)
(var jnew_1 nil)
(var jm_getInstance nil)
(var jm_add nil)
(var jm_toString nil)
(var jm_getName nil)

(set jstatic_hashtable (fn jstatic_hashtable []
  (when (= jcell_hashtable :jnone) (set jcell_hashtable (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable)))
  jcell_hashtable))
(set jsetstatic_hashtable (fn jsetstatic_hashtable [value] (set jcell_hashtable value)))

    
(set jnew_1 (fn jnew_1 [_name]
    (var this (JR/constructorTable @{:jclass "Feature" :jname "org.allbinary.game.configuration.feature.Feature" :f_name nil} jproto))
    
        (set (this :f_name) _name)
        (jm_add _name this)
        (JR/invoke (ChangedGameFeatureListener/jm_getInstance) :jm_add this)
    this))
    
(set jm_getInstance (fn jm_getInstance [_name]
        (JR/invoke (jstatic_hashtable) :jm_get _name)))
    
(set jm_add (fn jm_add [_name _gameFeature]
        (JR/invoke (jstatic_hashtable) :jm_put _name _gameFeature)))
    
(set jm_toString (fn jm_toString [this]
        (JR/invoke this :jm_getName)))
    
(set jm_getName (fn jm_getName [this]
        (this :f_name)))

(set jproto @{:java-type "Feature" :java-interfaces [] :jm_toString jm_toString :jm_toString_0 jm_toString :jm_getName jm_getName :jm_getName_0 jm_getName})


