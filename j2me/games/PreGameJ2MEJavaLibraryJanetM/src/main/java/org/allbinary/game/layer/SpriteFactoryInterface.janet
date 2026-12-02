# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class SpriteFactoryInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_createSprite nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "SpriteFactoryInterface" :jname "org.allbinary.game.layer.SpriteFactoryInterface"} jproto))
    this))

    
(set jm_createSprite (fn jm_createSprite [this _image _frameWidth _frameHeight]
    (error (JR/newException "AbstractMethodError" "createSprite"))))

(set jproto @{:java-type "SpriteFactoryInterface" :java-interfaces [] :jm_createSprite jm_createSprite :types_jm_createSprite_3 ["Any" "Image" "INT" "INT" ]  :jm_createSprite_3 jm_createSprite})


