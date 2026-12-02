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
# package org.allbinary.game.score

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LastFetchHighScoresFactory/jm_getInstance [& args] (JR/call jfile "./LastFetchHighScoresFactory" "jm_getInstance" args))
(defn- NullHighScoresSingletonFactory/jm_getInstance [& args] (JR/call jfile "./NullHighScoresSingletonFactory" "jm_getInstance" args))

# Java class HighScoresHelperBase
(var jproto nil)
(var jnew_0 nil)
(var jm_setHighScoresArray nil)
(var jm_getNextHighScores nil)
(var jm_isAnyHighScores nil)
(var jm_setSelectedHighScores nil)
(var jm_getSelectedHighScores nil)
(var jm_getHighScoresArray nil)
(var jm_selectHighScores nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "HighScoresHelperBase" :jname "org.allbinary.game.score.HighScoresHelperBase" :f_logUtil nil :f_highScoresArrayP nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_highScoresArrayP ((LastFetchHighScoresFactory/jm_getInstance) :f_highScoresArray))
    this))

    
(set jm_setHighScoresArray (fn jm_setHighScoresArray [this _highScoresArrayP]
        (if (not (nil? _highScoresArrayP))
            (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (_commonStrings :f_START)) :jm_appendint (length _highScoresArrayP)) :jm_toString) this "setHighScoresArray"))
            (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_putF (_commonStrings :f_START) this "setHighScoresArray")))
        (set (this :f_highScoresArrayP) _highScoresArrayP)))
    
(set jm_getNextHighScores (fn jm_getNextHighScores [this]
        (NullHighScoresSingletonFactory/jm_getInstance)))
    
(set jm_isAnyHighScores (fn jm_isAnyHighScores [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setSelectedHighScores (fn jm_setSelectedHighScores [this _selectedHighScores]
    nil))
    
(set jm_getSelectedHighScores (fn jm_getSelectedHighScores [this]
        (NullHighScoresSingletonFactory/jm_getInstance)))
    
(set jm_getHighScoresArray (fn jm_getHighScoresArray [this]
        (this :f_highScoresArrayP)))
    
(set jm_selectHighScores (fn jm_selectHighScores [this]
    nil))

(set jproto @{:java-type "HighScoresHelperBase" :java-interfaces ["HighScoresHelperBaseInterface" ] :jm_setHighScoresArray jm_setHighScoresArray :jm_setHighScoresArray_1 jm_setHighScoresArray :jm_getNextHighScores jm_getNextHighScores :jm_getNextHighScores_0 jm_getNextHighScores :jm_isAnyHighScores jm_isAnyHighScores :jm_isAnyHighScores_0 jm_isAnyHighScores :jm_setSelectedHighScores jm_setSelectedHighScores :types_jm_setSelectedHighScores_1 ["Any" "HighScores" ]  :jm_setSelectedHighScores_1 jm_setSelectedHighScores :jm_getSelectedHighScores jm_getSelectedHighScores :jm_getSelectedHighScores_0 jm_getSelectedHighScores :jm_getHighScoresArray jm_getHighScoresArray :jm_getHighScoresArray_0 jm_getHighScoresArray :jm_selectHighScores jm_selectHighScores :jm_selectHighScores_0 jm_selectHighScores})


