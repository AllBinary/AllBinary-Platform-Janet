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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ArtificialIntelligence/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/ai/ArtificialIntelligence" "jm_getInstance" args))
(defn- CollidableNeverCollideBehaviorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/collision/CollidableNeverCollideBehaviorFactory" "jm_getInstance" args))
(defn- RectangleFactory/jstatic_SINGLETON [& args] (JR/call jfile "../../../../org/allbinary/graphics/RectangleFactory" "jstatic_SINGLETON" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- ViewPositionBase/jstatic_NULL_VIEW_POSITION [& args] (JR/call jfile "../../../../org/allbinary/view/ViewPositionBase" "jstatic_NULL_VIEW_POSITION" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(import ./AllBinaryGameLayer :as AllBinaryGameLayer)

# Java class CollidableCompositeLayer
(var jproto nil)
(var jcell_NULL_COLLIDABLE_COMPOSITE_LAYER :jnone)
(var jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER nil)
(var jsetstatic_NULL_COLLIDABLE_COMPOSITE_LAYER nil)
(var jnew_4 nil)
(var jm_getNullInstance nil)
(var jm_getArtificialIntelligenceInterface nil)
(var jm_getCollidableInferface nil)
(var jm_setCollidableInferface nil)
(var jm_implmentsCollidableInterface nil)
(var jm_toStringAppend nil)
(var jm_toString nil)

(set jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER (fn jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER []
  (when (= jcell_NULL_COLLIDABLE_COMPOSITE_LAYER :jnone) (set jcell_NULL_COLLIDABLE_COMPOSITE_LAYER ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_NULL_COLLIDABLE_COMPOSITE_LAYER))
(set jsetstatic_NULL_COLLIDABLE_COMPOSITE_LAYER (fn jsetstatic_NULL_COLLIDABLE_COMPOSITE_LAYER [value] (set jcell_NULL_COLLIDABLE_COMPOSITE_LAYER value)))

    
(set jm_getNullInstance (fn jm_getNullInstance []
        (if (= (jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_NULL_COLLIDABLE_COMPOSITE_LAYER (jnew_4 ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (RectangleFactory/jstatic_SINGLETON) (ViewPositionBase/jstatic_NULL_VIEW_POSITION) (CollidableNeverCollideBehaviorFactory/jm_getInstance)))))
        (jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER)))
    
(set jnew_4 (fn jnew_4 [_name _layerInfo _viewPosition _collidableBaseBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "CollidableCompositeLayer" :jname "org.allbinary.game.layer.CollidableCompositeLayer" :f_collidableInferface nil} jproto))
        (JR/initReceiver this AllBinaryGameLayer/jproto AllBinaryGameLayer/jnew_3 _name _layerInfo _viewPosition)
    (put this :f_collidableInferface (JR/invoke (CollidableNeverCollideBehaviorFactory/jm_getInstance) :jm_createBehavior))
        (if (not= _collidableBaseBehaviorFactory (CollidableNeverCollideBehaviorFactory/jm_getInstance))
            (do
            (JR/invoke this :jm_setCollidableInferface (JR/invoke _collidableBaseBehaviorFactory :jm_createBehavior))))
    this))
    
(set jm_getArtificialIntelligenceInterface (fn jm_getArtificialIntelligenceInterface [this]
        (ForcedLogUtil/jm_log ((this :f_commonStrings) :f_NOT_IMPLEMENTED) this)
        (ArtificialIntelligence/jm_getInstance)))
    
(set jm_getCollidableInferface (fn jm_getCollidableInferface [this]
        (this :f_collidableInferface)))
    
(set jm_setCollidableInferface (fn jm_setCollidableInferface [this _collidableInferface]
        (set (this :f_collidableInferface) _collidableInferface)))
    
(set jm_implmentsCollidableInterface (fn jm_implmentsCollidableInterface [this]
        true))
    
(set jm_toStringAppend (fn jm_toStringAppend [this _stringBuffer]
        (var _commonSeps (CommonSeps/jm_getInstance))
        (JR/invokeFrom AllBinaryGameLayer/jproto this :jm_toStringAppend _stringBuffer)
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_NEW_LINE))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (JR/invoke this :jm_getCollidableInferface) :jm_toString))))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke this :jm_toStringAppend _stringBuffer)
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto (table/setproto @{:java-type "CollidableCompositeLayer" :java-interfaces ["CollidableInterfaceCompositeInterface" ] :jm_getArtificialIntelligenceInterface jm_getArtificialIntelligenceInterface :jm_getArtificialIntelligenceInterface_0 jm_getArtificialIntelligenceInterface :jm_getCollidableInferface jm_getCollidableInferface :jm_getCollidableInferface_0 jm_getCollidableInferface :jm_setCollidableInferface jm_setCollidableInferface :types_jm_setCollidableInferface_1 ["Any" "CollidableBaseBehavior" ]  :jm_setCollidableInferface_1 jm_setCollidableInferface :jm_implmentsCollidableInterface jm_implmentsCollidableInterface :jm_implmentsCollidableInterface_0 jm_implmentsCollidableInterface :jm_toStringAppend jm_toStringAppend :types_jm_toStringAppend_1 ["Any" "StringMaker" ]  :jm_toStringAppend_1 jm_toStringAppend :jm_toString jm_toString :jm_toString_0 jm_toString} AllBinaryGameLayer/jproto))


