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
# package org.allbinary.game.paint

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ColorChangeEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/ColorChangeEventHandler" "jm_getInstance" args))
(import ./BasicGameDemoPaintable :as BasicGameDemoPaintable)

# Java class GameScrollMenuPaintable
(var jproto nil)
(var jnew_4 nil)
(var jm_setState nil)
(var jm_onEvent nil)
(var jm_setColor nil)

    
(set jnew_4 (fn jnew_4 [_mainDemoStatePaintable _ownershipPaintable _helpPaintableInterface _basicColor]
    (var this (JR/constructorTable @{:jclass "GameScrollMenuPaintable" :jname "org.allbinary.game.paint.GameScrollMenuPaintable"} jproto))
        (JR/initReceiver this BasicGameDemoPaintable/jproto BasicGameDemoPaintable/jnew_3 _mainDemoStatePaintable _ownershipPaintable _helpPaintableInterface)
        (JR/invoke this :jm_setColor _basicColor)
        (JR/invoke (ColorChangeEventHandler/jm_getInstance) :jm_addListenerInterface this)
    this))
    
(set jm_setState (fn jm_setState [this _state]
        (JR/invoke this :jm_setCurrentStatePaintable (JR/invoke this :jm_getMainDemoStatePaintable))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
    nil))
    
(set jm_setColor (fn jm_setColor [this _basicColor]
        (var _mainGameDemoStatePaintable (JR/invoke this :jm_getMainDemoStatePaintable))
        (var _formPaintable (JR/invoke _mainGameDemoStatePaintable :jm_getMenuPaintableInterface))
        (var _scrollSelectionForm (JR/invoke _formPaintable :jm_getForm))
        (JR/invoke (JR/invoke _mainGameDemoStatePaintable :jm_getOwnershipPaintableInterface) :jm_setBasicColorP _basicColor)
        (JR/invoke _scrollSelectionForm :jm_setButtonBasicColor _basicColor)
        (var _item nil)
        (var _stringComponent nil)
        (do
            (var _index (JR/i32 (- (JR/invoke _scrollSelectionForm :jm_size) 1)))
            (while (>= _index 0)
                (do
            (set _item (JR/invoke _scrollSelectionForm :jm_get _index))
            (set _stringComponent (JR/invoke _item :jm_getLabelStringComponent))
            (if (not (nil? _stringComponent))
                (do
                (JR/invoke _stringComponent :jm_setForegroundBasicColor _basicColor))))
                (do (set _index (JR/i32 (- _index 1))))))))

(set jproto (table/setproto @{:java-type "GameScrollMenuPaintable" :java-interfaces ["ColorChangeListener" ] :jm_setState jm_setState :jm_setState_1 jm_setState :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_setColor jm_setColor :types_jm_setColor_1 ["Any" "BasicColor" ]  :jm_setColor_1 jm_setColor} BasicGameDemoPaintable/jproto))


