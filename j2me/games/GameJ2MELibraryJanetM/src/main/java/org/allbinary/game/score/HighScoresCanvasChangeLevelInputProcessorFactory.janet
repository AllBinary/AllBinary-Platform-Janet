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
(defn- HighScoresCanvasLevelChangeInputProcessor/jnew_1 [& args] (JR/call jfile "./HighScoresCanvasLevelChangeInputProcessor" "jnew_1" args))

# Java class HighScoresCanvasChangeLevelInputProcessorFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "HighScoresCanvasChangeLevelInputProcessorFactory" :jname "org.allbinary.game.score.HighScoresCanvasChangeLevelInputProcessorFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _highScoresCanvas]
        (HighScoresCanvasLevelChangeInputProcessor/jnew_1 _highScoresCanvas)))

(set jproto @{:java-type "HighScoresCanvasChangeLevelInputProcessorFactory" :java-interfaces ["HighScoresCanvasInputProcessorFactoryInterface" ] :jm_getInstance jm_getInstance :types_jm_getInstance_1 ["Any" "HighScoresCanvas" ]  :jm_getInstance_1 jm_getInstance})


