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
# package org.allbinary.game.score

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- HighScores/jnew_3 [& args] (JR/call jfile "./HighScores" "jnew_3" args))

# Java class RemoteErrorHighScoresSingletonFactory
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (HighScores/jnew_3 ((CommonStrings/jm_getInstance) :f_LOADING) "Remote High Scores Did Not Load" ((CommonStrings/jm_getInstance) :f_PERIODS))))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "RemoteErrorHighScoresSingletonFactory" :jname "org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))

(set jproto @{:java-type "RemoteErrorHighScoresSingletonFactory" :java-interfaces [] })


