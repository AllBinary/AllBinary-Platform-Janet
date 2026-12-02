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
# package org.allbinary.graphics.pipeline

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- MyRandomFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/rand/MyRandomFactory" "jm_getInstance" args))
(defn- BasicGraphicsPipeline/jnew_1 [& args] (JR/call jfile "./BasicGraphicsPipeline" "jnew_1" args))

# Java class RandomTranslation
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "RandomTranslation" :jname "org.allbinary.graphics.pipeline.RandomTranslation"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [_vector _howMuch]
        (var _myRandomFactory (MyRandomFactory/jm_getInstance))
        (var _x (JR/i32 (- (JR/invoke _myRandomFactory :jm_getNextInt _howMuch))))
        (var _y (JR/invoke _myRandomFactory :jm_getNextInt _howMuch))
        (var _graphicsPipe (BasicGraphicsPipeline/jnew_1 _vector))
        (JR/invoke _graphicsPipe :jm_createMatrix)
        (JR/invoke _graphicsPipe :jm_translate _x _y)
        (JR/invoke _graphicsPipe :jm_getMatrix)))

(set jproto @{:java-type "RandomTranslation" :java-interfaces [] })


