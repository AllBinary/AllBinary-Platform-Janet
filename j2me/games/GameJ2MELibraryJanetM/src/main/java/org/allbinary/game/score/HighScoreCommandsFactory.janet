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
(import ./HighScoreCommandsBaseFactory :as HighScoreCommandsBaseFactory)
(defn- HighScoreCommands/jm_getInstance [& args] (JR/call jfile "./HighScoreCommands" "jm_getInstance" args))

# Java class HighScoreCommandsFactory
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
    (var this (JR/constructorTable @{:jclass "HighScoreCommandsFactory" :jname "org.allbinary.game.score.HighScoreCommandsFactory"} jproto))
        (JR/initReceiver this HighScoreCommandsBaseFactory/jproto HighScoreCommandsBaseFactory/jnew_1 @[((HighScoreCommands/jm_getInstance) :f_PERSONAL) ((HighScoreCommands/jm_getInstance) :f_WORLD)])
    this))

(set jproto (table/setproto @{:java-type "HighScoreCommandsFactory" :java-interfaces [] } HighScoreCommandsBaseFactory/jproto))


