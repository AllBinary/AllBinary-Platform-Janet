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
# package org.allbinary.layer

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicGroupFactory/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/game/identification/BasicGroupFactory" "jm_getInstance" args))
(defn- RectangleFactory/jstatic_SINGLETON [& args] (JR/call jfile "../../../org/allbinary/graphics/RectangleFactory" "jstatic_SINGLETON" args))
(defn- OpenGLFeatureUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/graphics/opengles/OpenGLFeatureUtil" "jm_getInstance" args))
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- PositionStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/math/PositionStrings" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- ViewPositionBase/jstatic_NULL_VIEW_POSITION [& args] (JR/call jfile "../../../org/allbinary/view/ViewPositionBase" "jstatic_NULL_VIEW_POSITION" args))
(defn- ViewPositionEvent/jnew_1 [& args] (JR/call jfile "../../../org/allbinary/view/event/ViewPositionEvent" "jnew_1" args))
(import ../../../java/lang/Integer :as Integer)
(import ./Layer :as Layer)

# Java class AllBinaryLayer
(var jproto nil)
(var jcell_NULL_ALLBINARY_LAYER :jnone)
(var jstatic_NULL_ALLBINARY_LAYER nil)
(var jsetstatic_NULL_ALLBINARY_LAYER nil)
(var jcell_TYPE :jnone)
(var jstatic_TYPE nil)
(var jsetstatic_TYPE nil)
(var jnew_3 nil)
(var jm_setPosition nil)
(var jm_moveDXYZ nil)
(var jm_getXP nil)
(var jm_getYP nil)
(var jm_getZP nil)
(var jm_getWidth nil)
(var jm_getHeight nil)
(var jm_setVisible nil)
(var jm_isVisible nil)
(var jm_paint nil)
(var jm_onChangeEvent nil)
(var jm_paintThreed nil)
(var jm_getX2 nil)
(var jm_getY2 nil)
(var jm_getZ2 nil)
(var jm_getName nil)
(var jm_setHalfWidth nil)
(var jm_getHalfWidth nil)
(var jm_setHalfHeight nil)
(var jm_getHalfHeight nil)
(var jm_getHalfDepth nil)
(var jm_getViewPosition nil)
(var jm_setViewPosition nil)
(var jm_getGroupInterface nil)
(var jm_implmentsTickableInterface nil)
(var jm_implmentsGameInputInterface nil)
(var jm_implmentsArtificialIntelligenceCompositeInterface nil)
(var jm_implmentsCollidableInterface nil)
(var jm_implementsThreedInterface nil)
(var jm_getType nil)
(var jm_getMultiPlayerType nil)
(var jm_toStringAppend nil)
(var jm_toString nil)

(set jstatic_NULL_ALLBINARY_LAYER (fn jstatic_NULL_ALLBINARY_LAYER []
  (when (= jcell_NULL_ALLBINARY_LAYER :jnone) (set jcell_NULL_ALLBINARY_LAYER (jnew_3 ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (RectangleFactory/jstatic_SINGLETON) (ViewPositionBase/jstatic_NULL_VIEW_POSITION))))
  jcell_NULL_ALLBINARY_LAYER))
(set jsetstatic_NULL_ALLBINARY_LAYER (fn jsetstatic_NULL_ALLBINARY_LAYER [value] (set jcell_NULL_ALLBINARY_LAYER value)))

(set jstatic_TYPE (fn jstatic_TYPE []
  (when (= jcell_TYPE :jnone) (set jcell_TYPE "Type: "))
  jcell_TYPE))
(set jsetstatic_TYPE (fn jsetstatic_TYPE [value] (set jcell_TYPE value)))

    
(set jnew_3 (fn jnew_3 [_name _rectangle _viewPosition]
    (var this (JR/constructorTable @{:jclass "AllBinaryLayer" :jname "org.allbinary.layer.AllBinaryLayer" :f_viewPositionEvent nil :f_halfWidth 0 :f_halfHeight 0 :f_name nil :f_viewPosition nil} jproto))
        (JR/initReceiver this Layer/jproto Layer/jnew_2 (JR/invoke _rectangle :jm_getWidth) (JR/invoke _rectangle :jm_getHeight))
    (put this :f_viewPositionEvent (ViewPositionEvent/jnew_1 this))
    
    
    
    (put this :f_viewPosition (ViewPositionBase/jstatic_NULL_VIEW_POSITION))
        (var _localName nil)
        (set _localName (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append _name) :jm_append ((CommonSeps/jm_getInstance) :f_COLON)) :jm_append (Integer/jm_toHexString (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode this))) :jm_toString))
        (set (this :f_name) _localName)
        (var _point (JR/invoke _rectangle :jm_getPoint))
        (JR/invoke this :jm_setPosition (JR/invoke _point :jm_getX) (JR/invoke _point :jm_getY) (JR/invoke _point :jm_getZ))
        (JR/invoke this :jm_setHalfWidth (brshift (JR/invoke this :jm_getWidth) 1))
        (JR/invoke this :jm_setHalfHeight (brshift (JR/invoke this :jm_getHeight) 1))
        (set (this :f_viewPosition) _viewPosition)
        (JR/invoke (this :f_viewPosition) :jm_setAllbinaryLayer this)
    this))
    
(set jm_setPosition (fn jm_setPosition [this _x _y _z]
        (JR/invokeFrom Layer/jproto this :jm_setPosition _x _y _z)))
    
(set jm_moveDXYZ (fn jm_moveDXYZ [this _dx _dy _dz]
        (JR/invokeFrom Layer/jproto this :jm_moveDXYZ _dx _dy _dz)))
    
(set jm_getXP (fn jm_getXP [this]
        (JR/invokeFrom Layer/jproto this :jm_getXP)))
    
(set jm_getYP (fn jm_getYP [this]
        (JR/invokeFrom Layer/jproto this :jm_getYP)))
    
(set jm_getZP (fn jm_getZP [this]
        (JR/invokeFrom Layer/jproto this :jm_getZP)))
    
(set jm_getWidth (fn jm_getWidth [this]
        (JR/invokeFrom Layer/jproto this :jm_getWidth)))
    
(set jm_getHeight (fn jm_getHeight [this]
        (JR/invokeFrom Layer/jproto this :jm_getHeight)))
    
(set jm_setVisible (fn jm_setVisible [this _visible]
        (JR/invokeFrom Layer/jproto this :jm_setVisible _visible)))
    
(set jm_isVisible (fn jm_isVisible [this]
        (JR/invokeFrom Layer/jproto this :jm_isVisible)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invokeFrom Layer/jproto this :jm_paint _graphics)))
    
(set jm_onChangeEvent (fn jm_onChangeEvent [this _layerManagerEvent]
    nil))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
    nil))
    
(set jm_getX2 (fn jm_getX2 [this]
        (JR/i32 (+ (JR/invoke this :jm_getXP) (JR/invoke this :jm_getWidth)))))
    
(set jm_getY2 (fn jm_getY2 [this]
        (JR/i32 (+ (JR/invoke this :jm_getYP) (JR/invoke this :jm_getHeight)))))
    
(set jm_getZ2 (fn jm_getZ2 [this]
        (JR/i32 (+ (JR/invoke this :jm_getZP) (JR/invoke this :jm_getDepth)))))
    
(set jm_getName (fn jm_getName [this]
        (this :f_name)))
    
(set jm_setHalfWidth (fn jm_setHalfWidth [this _halfWidth]
        (set (this :f_halfWidth) _halfWidth)))
    
(set jm_getHalfWidth (fn jm_getHalfWidth [this]
        (this :f_halfWidth)))
    
(set jm_setHalfHeight (fn jm_setHalfHeight [this _halfHeight]
        (set (this :f_halfHeight) _halfHeight)))
    
(set jm_getHalfHeight (fn jm_getHalfHeight [this]
        (this :f_halfHeight)))
    
(set jm_getHalfDepth (fn jm_getHalfDepth [this]
        (JR/idiv (JR/i32 (JR/invoke this :jm_getDepth)) 2)))
    
(set jm_getViewPosition (fn jm_getViewPosition [this]
        (this :f_viewPosition)))
    
(set jm_setViewPosition (fn jm_setViewPosition [this _viewPosition]
        (set (this :f_viewPosition) _viewPosition)))
    
(set jm_getGroupInterface (fn jm_getGroupInterface [this]
        ((BasicGroupFactory/jm_getInstance) :f_NONE_ARRAY)))
    
(set jm_implmentsTickableInterface (fn jm_implmentsTickableInterface [this]
        false))
    
(set jm_implmentsGameInputInterface (fn jm_implmentsGameInputInterface [this]
        false))
    
(set jm_implmentsArtificialIntelligenceCompositeInterface (fn jm_implmentsArtificialIntelligenceCompositeInterface [this]
        false))
    
(set jm_implmentsCollidableInterface (fn jm_implmentsCollidableInterface [this]
        false))
    
(set jm_implementsThreedInterface (fn jm_implementsThreedInterface [this]
        (JR/invoke (OpenGLFeatureUtil/jm_getInstance) :jm_isAnyThreed)))
    
(set jm_getType (fn jm_getType [this]
        (JR/i32 (- 1))))
    
(set jm_getMultiPlayerType (fn jm_getMultiPlayerType [this]
        (JR/i32 (- 1))))
    
(set jm_toStringAppend (fn jm_toStringAppend [this _stringBuffer]
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _positionStrings (PositionStrings/jm_getInstance))
        (var _commonLabels (CommonLabels/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append (JR/invoke this :jm_getName))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_COLON))
        (JR/invoke _stringBuffer :jm_append (jstatic_TYPE))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getType))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_X_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getXP))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_Y_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getYP))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_Z_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getZP))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (_commonLabels :f_WIDTH_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getWidth))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (_commonLabels :f_HEIGHT_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getHeight))))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke this :jm_toStringAppend _stringBuffer)
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto (table/setproto @{:java-type "AllBinaryLayer" :java-interfaces ["LayerInterface" ] :jm_setPosition jm_setPosition :jm_setPosition_3 jm_setPosition :jm_moveDXYZ jm_moveDXYZ :jm_moveDXYZ_3 jm_moveDXYZ :jm_getXP jm_getXP :jm_getXP_0 jm_getXP :jm_getYP jm_getYP :jm_getYP_0 jm_getYP :jm_getZP jm_getZP :jm_getZP_0 jm_getZP :jm_getWidth jm_getWidth :jm_getWidth_0 jm_getWidth :jm_getHeight jm_getHeight :jm_getHeight_0 jm_getHeight :jm_setVisible jm_setVisible :jm_setVisible_1 jm_setVisible :jm_isVisible jm_isVisible :jm_isVisible_0 jm_isVisible :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_onChangeEvent jm_onChangeEvent :types_jm_onChangeEvent_1 ["Any" "ViewPositionEvent" ]  :jm_onChangeEvent_1 jm_onChangeEvent :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed :jm_getX2 jm_getX2 :jm_getX2_0 jm_getX2 :jm_getY2 jm_getY2 :jm_getY2_0 jm_getY2 :jm_getZ2 jm_getZ2 :jm_getZ2_0 jm_getZ2 :jm_getName jm_getName :jm_getName_0 jm_getName :jm_setHalfWidth jm_setHalfWidth :jm_setHalfWidth_1 jm_setHalfWidth :jm_getHalfWidth jm_getHalfWidth :jm_getHalfWidth_0 jm_getHalfWidth :jm_setHalfHeight jm_setHalfHeight :jm_setHalfHeight_1 jm_setHalfHeight :jm_getHalfHeight jm_getHalfHeight :jm_getHalfHeight_0 jm_getHalfHeight :jm_getHalfDepth jm_getHalfDepth :jm_getHalfDepth_0 jm_getHalfDepth :jm_getViewPosition jm_getViewPosition :jm_getViewPosition_0 jm_getViewPosition :jm_setViewPosition jm_setViewPosition :types_jm_setViewPosition_1 ["Any" "ViewPositionBase" ]  :jm_setViewPosition_1 jm_setViewPosition :jm_getGroupInterface jm_getGroupInterface :jm_getGroupInterface_0 jm_getGroupInterface :jm_implmentsTickableInterface jm_implmentsTickableInterface :jm_implmentsTickableInterface_0 jm_implmentsTickableInterface :jm_implmentsGameInputInterface jm_implmentsGameInputInterface :jm_implmentsGameInputInterface_0 jm_implmentsGameInputInterface :jm_implmentsArtificialIntelligenceCompositeInterface jm_implmentsArtificialIntelligenceCompositeInterface :jm_implmentsArtificialIntelligenceCompositeInterface_0 jm_implmentsArtificialIntelligenceCompositeInterface :jm_implmentsCollidableInterface jm_implmentsCollidableInterface :jm_implmentsCollidableInterface_0 jm_implmentsCollidableInterface :jm_implementsThreedInterface jm_implementsThreedInterface :jm_implementsThreedInterface_0 jm_implementsThreedInterface :jm_getType jm_getType :jm_getType_0 jm_getType :jm_getMultiPlayerType jm_getMultiPlayerType :jm_getMultiPlayerType_0 jm_getMultiPlayerType :jm_toStringAppend jm_toStringAppend :types_jm_toStringAppend_1 ["Any" "StringMaker" ]  :jm_toStringAppend_1 jm_toStringAppend :jm_toString jm_toString :jm_toString_0 jm_toString} Layer/jproto))


