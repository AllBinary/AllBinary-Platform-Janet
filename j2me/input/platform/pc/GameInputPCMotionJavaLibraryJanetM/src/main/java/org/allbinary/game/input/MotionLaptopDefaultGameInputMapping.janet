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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GamePersistanceStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/GamePersistanceStrings" "jm_getInstance" args))
(import ../../../../org/allbinary/game/input/mapping/PersistentInputMapping :as PersistentInputMapping)
(defn- BasicTouchInputFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/BasicTouchInputFactory" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- PCKeyFactory/jm_getInstance [& args] (JR/call jfile "./PCKeyFactory" "jm_getInstance" args))
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "./GameKeyFactory" "jm_getInstance" args))

# Java class MotionLaptopDefaultGameInputMapping
(var jproto nil)
(var jnew_0 nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "MotionLaptopDefaultGameInputMapping" :jname "org.allbinary.game.input.MotionLaptopDefaultGameInputMapping"} jproto))
        (JR/initReceiver this PersistentInputMapping/jproto PersistentInputMapping/jnew_1 ((GamePersistanceStrings/jm_getInstance) :f_DEFAULT_INPUT_MAPPING_RECORD_ID))
        (var _pcKeyFactory (PCKeyFactory/jm_getInstance))
        (var _inputToGameKeyMapping (JR/invoke this :jm_getInputMapping))
        (var _gameKeyFactory (GameKeyFactory/jm_getInstance))
        (var _touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
        (var _basicTouchInputFactory (BasicTouchInputFactory/jm_getInstance))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_FIRE) (_pcKeyFactory :f_ENTER))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM1) (_pcKeyFactory :f_FOUR))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM1) (_pcKeyFactory :f__P))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM1) (_pcKeyFactory :f_p))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_UP) (_pcKeyFactory :f_DPAD_UP))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_DOWN) (_pcKeyFactory :f_DPAD_DOWN))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEFT) (_pcKeyFactory :f_DPAD_LEFT))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_RIGHT) (_pcKeyFactory :f_DPAD_RIGHT))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM7) (_pcKeyFactory :f__Y))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM9) (_pcKeyFactory :f__I))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_UP) (_pcKeyFactory :f__U))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEFT) (_pcKeyFactory :f__H))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_RIGHT) (_pcKeyFactory :f__J))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_DOWN) (_pcKeyFactory :f__N))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM5) (_pcKeyFactory :f__M))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM7) (_pcKeyFactory :f_y))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM9) (_pcKeyFactory :f_i))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_UP) (_pcKeyFactory :f_u))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEFT) (_pcKeyFactory :f_h))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_RIGHT) (_pcKeyFactory :f_j))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_DOWN) (_pcKeyFactory :f_n))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM5) (_pcKeyFactory :f_m))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM7) (_pcKeyFactory :f__Q))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM9) (_pcKeyFactory :f__E))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_UP) (_pcKeyFactory :f__W))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEFT) (_pcKeyFactory :f__A))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_RIGHT) (_pcKeyFactory :f__D))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_DOWN) (_pcKeyFactory :f__S))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM5) (_pcKeyFactory :f__X))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM7) (_pcKeyFactory :f_q))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM9) (_pcKeyFactory :f_e))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_UP) (_pcKeyFactory :f_w))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEFT) (_pcKeyFactory :f_a))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_RIGHT) (_pcKeyFactory :f_d))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_DOWN) (_pcKeyFactory :f_s))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM5) (_pcKeyFactory :f_x))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_UP) (_touchMotionGestureFactory :f_UP))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_DOWN) (_touchMotionGestureFactory :f_DOWN))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEFT) (_touchMotionGestureFactory :f_LEFT))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_RIGHT) (_touchMotionGestureFactory :f_RIGHT))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_UP) (_basicTouchInputFactory :f_UP))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEFT) (_basicTouchInputFactory :f_LEFT))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_RIGHT) (_basicTouchInputFactory :f_RIGHT))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_DOWN) (_basicTouchInputFactory :f_DOWN))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM0) (_basicTouchInputFactory :f_SPECIAL_BUTTON_FIVE))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM7) (_basicTouchInputFactory :f_SPECIAL_BUTTON_FOUR))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM9) (_basicTouchInputFactory :f_SPECIAL_BUTTON_THREE))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM1) (_basicTouchInputFactory :f_SPECIAL_BUTTON_TWO))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM3) (_basicTouchInputFactory :f_SPECIAL_BUTTON_ONE))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM2) (_basicTouchInputFactory :f_SPECIAL_BUTTON_SIX))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM3) (_pcKeyFactory :f_THREE))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM0) (_pcKeyFactory :f_ZERO))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM0) (_pcKeyFactory :f_ONE))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_NUM0) (_pcKeyFactory :f_SPACE))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_POUND) (_pcKeyFactory :f_DEL))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_POUND) (_pcKeyFactory :f_TWO))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_STAR) (_pcKeyFactory :f_ESCAPE))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_KEY_STAR) (_pcKeyFactory :f_STAR))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEVEL_DOWN) (_pcKeyFactory :f_COMMA))
        (JR/invoke _inputToGameKeyMapping :jm_add (_gameKeyFactory :f_LEVEL_UP) (_pcKeyFactory :f_PERIOD))
    this))

(set jproto (table/setproto @{:java-type "MotionLaptopDefaultGameInputMapping" :java-interfaces [] } PersistentInputMapping/jproto))


