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

# Java class HighScoresInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getList nil)
(var jm_addHighScore nil)
(var jm_getTotal nil)
(var jm_isBestScore nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "HighScoresInterface" :jname "org.allbinary.game.score.HighScoresInterface"} jproto))
    this))

    
(set jm_getList (fn jm_getList [this]
    (error (JR/newException "AbstractMethodError" "getList"))))
    
(set jm_addHighScore (fn jm_addHighScore [this _newHighScore]
    (error (JR/newException "AbstractMethodError" "addHighScore"))))
    
(set jm_getTotal (fn jm_getTotal [this]
    (error (JR/newException "AbstractMethodError" "getTotal"))))
    
(set jm_isBestScore (fn jm_isBestScore [this _newHighScore]
    (error (JR/newException "AbstractMethodError" "isBestScore"))))

(set jproto @{:java-type "HighScoresInterface" :java-interfaces [] :jm_getList jm_getList :jm_getList_0 jm_getList :jm_addHighScore jm_addHighScore :types_jm_addHighScore_1 ["Any" "HighScore" ]  :jm_addHighScore_1 jm_addHighScore :jm_getTotal jm_getTotal :jm_getTotal_0 jm_getTotal :jm_isBestScore jm_isBestScore :types_jm_isBestScore_1 ["Any" "HighScore" ]  :jm_isBestScore_1 jm_isBestScore})


