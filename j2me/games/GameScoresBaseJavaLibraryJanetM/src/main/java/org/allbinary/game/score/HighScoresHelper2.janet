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
(defn- CircularIndexUtil/jm_createInstanceAt [& args] (JR/call jfile "../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstanceAt" args))
(import ./HighScoresHelperBase :as HighScoresHelperBase)
(defn- NullHighScoresSingletonFactory/jm_getInstance [& args] (JR/call jfile "./NullHighScoresSingletonFactory" "jm_getInstance" args))

# Java class HighScoresHelper2
(var jproto nil)
(var jnew_0 nil)
(var jm_setSelectedHighScores nil)
(var jm_getSelectedHighScores nil)
(var jm_setHighScoresArray nil)
(var jm_selectHighScores nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "HighScoresHelper2" :jname "org.allbinary.game.score.HighScoresHelper2" :f_circularIndexUtil nil :f_selectedHighScores nil} jproto))
    (JR/initReceiver this HighScoresHelperBase/jproto HighScoresHelperBase/jnew_0)
    (put this :f_circularIndexUtil (CircularIndexUtil/jm_createInstanceAt 0 0))
    (put this :f_selectedHighScores (NullHighScoresSingletonFactory/jm_getInstance))
    this))

    
(set jm_setSelectedHighScores (fn jm_setSelectedHighScores [this _selectedHighScores]
        (set (this :f_selectedHighScores) _selectedHighScores)))
    
(set jm_getSelectedHighScores (fn jm_getSelectedHighScores [this]
        (this :f_selectedHighScores)))
    
(set jm_setHighScoresArray (fn jm_setHighScoresArray [this _highScoresArrayP]
        (JR/invokeFrom HighScoresHelperBase/jproto this :jm_setHighScoresArray _highScoresArrayP)
        (JR/invoke (this :f_circularIndexUtil) :jm_setSize (length (this :f_highScoresArrayP)))
        (JR/invoke this :jm_selectHighScores)))
    
(set jm_selectHighScores (fn jm_selectHighScores [this]
    (label jreturn
        (if (= (length (this :f_highScoresArrayP)) 0)
            (do
            (JR/invoke this :jm_setSelectedHighScores (NullHighScoresSingletonFactory/jm_getInstance))
            (return jreturn)))
        (JR/invoke (this :f_circularIndexUtil) :jm_next)
        (var _highScores ((this :f_highScoresArrayP) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)))
        (var _index 0)
        (do
            (while (and (< (JR/invoke _highScores :jm_getTotal) 1) (< _index (length (this :f_highScoresArrayP))))
                (do
            (set _highScores ((this :f_highScoresArrayP) (JR/invoke (this :f_circularIndexUtil) :jm_next)))
            (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke this :jm_setSelectedHighScores _highScores))))

(set jproto (table/setproto @{:java-type "HighScoresHelper2" :java-interfaces [] :jm_setSelectedHighScores jm_setSelectedHighScores :types_jm_setSelectedHighScores_1 ["Any" "HighScores" ]  :jm_setSelectedHighScores_1 jm_setSelectedHighScores :jm_getSelectedHighScores jm_getSelectedHighScores :jm_getSelectedHighScores_0 jm_getSelectedHighScores :jm_setHighScoresArray jm_setHighScoresArray :jm_setHighScoresArray_1 jm_setHighScoresArray :jm_selectHighScores jm_selectHighScores :jm_selectHighScores_0 jm_selectHighScores} HighScoresHelperBase/jproto))


