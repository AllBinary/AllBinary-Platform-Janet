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
# package org.allbinary.animation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameConfigurationCentral/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/game/configuration/GameConfigurationCentral" "jm_getInstance" args))
(import ../../../org/allbinary/game/resource/FeaturedResourceFactory :as FeaturedResourceFactory)
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [& args] (JR/call jfile "../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- RectangleFactory/jstatic_SINGLETON [& args] (JR/call jfile "../../../org/allbinary/graphics/RectangleFactory" "jstatic_SINGLETON" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- NullAnimationFactory/jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY [& args] (JR/call jfile "./NullAnimationFactory" "jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY" args))

# Java class FeaturedAnimationInterfaceFactoryInterfaceFactory
(var jproto nil)
(var jcell_INSTANCE :jnone)
(var jstatic_INSTANCE nil)
(var jsetstatic_INSTANCE nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getRectangle nil)
(var jm_getRectangleXY nil)
(var jm_getProcedural nil)
(var jm_get nil)
(var jm_getBasicAnimationInterfaceFactoryInstance nil)

(set jstatic_INSTANCE (fn jstatic_INSTANCE []
  (when (= jcell_INSTANCE :jnone) (set jcell_INSTANCE (jnew_0)))
  jcell_INSTANCE))
(set jsetstatic_INSTANCE (fn jsetstatic_INSTANCE [value] (set jcell_INSTANCE value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "FeaturedAnimationInterfaceFactoryInterfaceFactory" :jname "org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory"} jproto))
    (JR/initReceiver this FeaturedResourceFactory/jproto FeaturedResourceFactory/jnew_0)
    this))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_INSTANCE)))
    
(set jm_getRectangle (fn jm_getRectangle [this _resource]
        (JR/invoke this :jm_getRectangleXY _resource 0 0)))
    
(set jm_getRectangleXY (fn jm_getRectangleXY [this _resource _x _y]
    (label jreturn
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _list (JR/invoke this :jm_getList))
        (var _scale (JR/invoke (JR/invoke ((GameConfigurationCentral/jm_getInstance) :f_SCALE) :jm_getValue) :jm_intValue))
        (var _size (JR/invoke (JR/invoke this :jm_getList) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (var _featureInterface ((_list :f_objectArray) _index))
            (if (JR/invoke _featureInterface :jm_isFeature)
                (do
                (var _rectangle (JR/invoke _featureInterface :jm_getRectangle _resource))
                (if (not= _rectangle (RectangleFactory/jstatic_SINGLETON))
                    (do
                    (return jreturn (Rectangle/jnew_3 (JR/invoke _pointFactory :jm_createXY _x _y) (brshift (JR/i32 (* (JR/invoke _rectangle :jm_getWidth) _scale)) 1) (brshift (JR/i32 (* (JR/invoke _rectangle :jm_getHeight) _scale)) 1))))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (error (JR/newException "Exception" (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "No rectangle available for current feature selection or Resource: ") :jm_append _resource) :jm_toString))))))
    
(set jm_getProcedural (fn jm_getProcedural [this _resource]
        (JR/invoke this :jm_getBasicAnimationInterfaceFactoryInstance _resource)))
    
(set jm_get (fn jm_get [this _resource]
        (JR/invoke this :jm_getBasicAnimationInterfaceFactoryInstance _resource)))
    
(set jm_getBasicAnimationInterfaceFactoryInstance (fn jm_getBasicAnimationInterfaceFactoryInstance [this _resource]
    (label jreturn
        (var _list (JR/invoke this :jm_getList))
        (var _resourceTypeAvailableList (BasicArrayListD/jnew_0))
        (var _size (JR/invoke (JR/invoke this :jm_getList) :jm_size))
        (var _featureInterface nil)
        (var _animationInterfaceFactoryInterface nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _featureInterface ((_list :f_objectArray) _index))
            (if (JR/invoke _featureInterface :jm_isFeature)
                (do
                (JR/invoke _resourceTypeAvailableList :jm_add _featureInterface)
                (set _animationInterfaceFactoryInterface (JR/invoke _featureInterface :jm_getBasicAnimationInterfaceFactoryInstance _resource))
                (if (not= _animationInterfaceFactoryInterface (NullAnimationFactory/jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY))
                    (do
                    (return jreturn _animationInterfaceFactoryInterface))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (if (> (JR/invoke _resourceTypeAvailableList :jm_size) 0)
            (do
            (var _NO_ANIMATION_AVAILABLE_FROM "No animation available from: ")
            (var _FOR_FACTORIES " factories: ")
            (var _FOR_RESOURCE " for Resource: ")
            (var _HAS_KEY " has: ")
            (var _RESOURCES_LABEL " resources ")
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append _NO_ANIMATION_AVAILABLE_FROM)
            (JR/invoke _stringBuffer :jm_appendint (JR/invoke _resourceTypeAvailableList :jm_size))
            (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_FORWARD_SLASH))
            (JR/invoke _stringBuffer :jm_appendint _size)
            (JR/invoke _stringBuffer :jm_append _FOR_FACTORIES)
            (var _size2 (JR/invoke _resourceTypeAvailableList :jm_size))
            (do
                (var _index 0)
                (while (< _index _size2)
                    (do
                (JR/invoke _stringBuffer :jm_append (JR/toString (JR/invoke _resourceTypeAvailableList :jm_get _index)))
                (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_COMMA_SEP)))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (JR/invoke _stringBuffer :jm_append _FOR_RESOURCE)
            (JR/invoke _stringBuffer :jm_append _resource)
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_NEW_LINE))
                (set _featureInterface ((_list :f_objectArray) _index))
                (if (JR/invoke _featureInterface :jm_isFeature)
                    (do
                    (JR/invoke _stringBuffer :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _featureInterface))
                    (JR/invoke _stringBuffer :jm_append _HAS_KEY)
                    (JR/invoke _stringBuffer :jm_appendint (JR/invoke (JR/invoke _featureInterface :jm_getHashtable) :jm_size))
                    (JR/invoke _stringBuffer :jm_append _RESOURCES_LABEL))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "Exception" (JR/invoke _stringBuffer :jm_toString))))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set _featureInterface ((_list :f_objectArray) _index))
                (JR/invoke _stringBuffer :jm_append (JR/invoke _featureInterface :jm_toString))
                (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE)))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (var _result (JR/invoke _stringBuffer :jm_toString))
            (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
            (error (JR/newException "Exception" (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringBuffer :jm_append "No feature resource type available for Resource: ") :jm_append _resource) :jm_append " Resource Factories Available: ") :jm_append _result) :jm_toString))))))))

(set jproto (table/setproto @{:java-type "FeaturedAnimationInterfaceFactoryInterfaceFactory" :java-interfaces [] :jm_getRectangle jm_getRectangle :types_jm_getRectangle_1 ["Any" "String" ]  :jm_getRectangle_1 jm_getRectangle :jm_getRectangleXY jm_getRectangleXY :types_jm_getRectangleXY_3 ["Any" "String" "INT" "INT" ]  :jm_getRectangleXY_3 jm_getRectangleXY :jm_getProcedural jm_getProcedural :types_jm_getProcedural_1 ["Any" "String" ]  :jm_getProcedural_1 jm_getProcedural :jm_get jm_get :types_jm_get_1 ["Any" "String" ]  :jm_get_1 jm_get :jm_getBasicAnimationInterfaceFactoryInstance jm_getBasicAnimationInterfaceFactoryInstance :types_jm_getBasicAnimationInterfaceFactoryInstance_1 ["Any" "String" ]  :jm_getBasicAnimationInterfaceFactoryInstance_1 jm_getBasicAnimationInterfaceFactoryInstance} FeaturedResourceFactory/jproto))


