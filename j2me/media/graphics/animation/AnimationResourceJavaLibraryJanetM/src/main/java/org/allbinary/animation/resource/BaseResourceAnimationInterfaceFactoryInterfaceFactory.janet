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
# package org.allbinary.animation.resource

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullAnimationFactory/jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY [& args] (JR/call jfile "../../../../org/allbinary/animation/NullAnimationFactory" "jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY" args))
(defn- ResourceLoadingLevelFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" "jm_getInstance" args))
(defn- RectangleFactory/jstatic_SINGLETON [& args] (JR/call jfile "../../../../org/allbinary/graphics/RectangleFactory" "jstatic_SINGLETON" args))
(defn- RectangleFactory/jstatic_ARRAY_OF_ARRAYS [& args] (JR/call jfile "../../../../org/allbinary/graphics/RectangleFactory" "jstatic_ARRAY_OF_ARRAYS" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))

# Java class BaseResourceAnimationInterfaceFactoryInterfaceFactory
(var jproto nil)
(var jnew_4 nil)
(var jm_getName nil)
(var jm_init nil)
(var jm_initImageCache nil)
(var jm_add nil)
(var jm_getBasicAnimationInterfaceFactoryInstance nil)
(var jm_getRectangle nil)
(var jm_addRectangle nil)
(var jm_getRectangleArrayOfArrays nil)
(var jm_addRectangleArrayOfArrays nil)
(var jm_isFeature nil)
(var jm_isLoadingLevel nil)
(var jm_toString nil)
(var jm_getHashtable nil)
(var jm_getRectangleHashtable nil)
(var jm_getRectangleArrayOfArraysHashtable nil)
(var jm_setInitialized nil)
(var jm_isInitialized nil)

    
(set jnew_4 (fn jnew_4 [_name _hashtable _rectangleHashtable _rectangleArrayHashtable]
    (var this (JR/constructorTable @{:jclass "BaseResourceAnimationInterfaceFactoryInterfaceFactory" :jname "org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory" :f_logUtil nil :f_commonStrings nil :f_hashtable nil :f_rectangleHashtable nil :f_rectangleArrayOfArraysHashtable nil :f_name nil :f_initialized false} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    
    
    
    
    
        (set (this :f_hashtable) _hashtable)
        (set (this :f_rectangleHashtable) _rectangleHashtable)
        (set (this :f_rectangleArrayOfArraysHashtable) _rectangleArrayHashtable)
        (set (this :f_name) _name)
    this))
    
(set jm_getName (fn jm_getName [this]
        (this :f_name)))
    
(set jm_init (fn jm_init [this _level]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Available List of Animations: ") :jm_append (JR/invoke (this :f_hashtable) :jm_toString)) :jm_toString) this (_commonStrings :f_INIT))
        (JR/invoke this :jm_setInitialized true)))
    
(set jm_initImageCache (fn jm_initImageCache [this _imageCache _level]
    nil))
    
(set jm_add (fn jm_add [this _resource _animationInterfaceFactoryInterface]
        (if (JR/invoke (this :f_hashtable) :jm_containsKey _resource)
            (do
            (error (JR/newException "Exception" (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Resource Already Created: ") :jm_append _resource) :jm_toString)))))
        (JR/invoke (this :f_hashtable) :jm_put _resource _animationInterfaceFactoryInterface)))
    
(set jm_getBasicAnimationInterfaceFactoryInstance (fn jm_getBasicAnimationInterfaceFactoryInstance [this _resource]
        (var _basicAnimationInterfaceFactoryInterfaceCanBeNull (JR/invoke (this :f_hashtable) :jm_get _resource))
        (if (nil? _basicAnimationInterfaceFactoryInterfaceCanBeNull)
            (do
            (break (NullAnimationFactory/jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY))))
        (break _basicAnimationInterfaceFactoryInterfaceCanBeNull)))
    
(set jm_getRectangle (fn jm_getRectangle [this _resource]
        (var _rectangleCanBeNull (JR/invoke (this :f_rectangleHashtable) :jm_get _resource))
        (if (nil? _rectangleCanBeNull)
            (do
            (break (RectangleFactory/jstatic_SINGLETON))))
        (break _rectangleCanBeNull)))
    
(set jm_addRectangle (fn jm_addRectangle [this _resource _rectangle]
        (JR/invoke (this :f_rectangleHashtable) :jm_put _resource _rectangle)))
    
(set jm_getRectangleArrayOfArrays (fn jm_getRectangleArrayOfArrays [this _resource]
        (var _valueCanBeNull (JR/invoke (this :f_rectangleArrayOfArraysHashtable) :jm_get _resource))
        (if (not (nil? _valueCanBeNull))
            (do
            (var _rectangleArrayOfArrays _valueCanBeNull)
            (break _rectangleArrayOfArrays))
            (do
            (break (RectangleFactory/jstatic_ARRAY_OF_ARRAYS))))))
    
(set jm_addRectangleArrayOfArrays (fn jm_addRectangleArrayOfArrays [this _resource _rectangleArrayOfArrays]
        (JR/invoke (this :f_rectangleArrayOfArraysHashtable) :jm_put _resource _rectangleArrayOfArrays)))
    
(set jm_isFeature (fn jm_isFeature [this]
        false))
    
(set jm_isLoadingLevel (fn jm_isLoadingLevel [this _level]
        (var _resourceLoadingLevelFactory (ResourceLoadingLevelFactory/jm_getInstance))
        (if (= _level (JR/invoke (_resourceLoadingLevelFactory :f_LOAD_ALL) :jm_getLevel))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_toString (fn jm_toString [this]
        (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/invoke (JR/classOf this) :jm_getName)) :jm_append ((CommonSeps/jm_getInstance) :f_SEMICOLON)) :jm_append ((CommonSeps/jm_getInstance) :f_SPACE)) :jm_append (this :f_name)) :jm_toString)))
    
(set jm_getHashtable (fn jm_getHashtable [this]
        (this :f_hashtable)))
    
(set jm_getRectangleHashtable (fn jm_getRectangleHashtable [this]
        (this :f_rectangleHashtable)))
    
(set jm_getRectangleArrayOfArraysHashtable (fn jm_getRectangleArrayOfArraysHashtable [this]
        (this :f_rectangleArrayOfArraysHashtable)))
    
(set jm_setInitialized (fn jm_setInitialized [this _initialized]
        (set (this :f_initialized) _initialized)))
    
(set jm_isInitialized (fn jm_isInitialized [this]
        (this :f_initialized)))

(set jproto @{:java-type "BaseResourceAnimationInterfaceFactoryInterfaceFactory" :java-interfaces ["FeatureResourceAnimationInterfaceFactoryInterface" ] :jm_getName jm_getName :jm_getName_0 jm_getName :jm_init jm_init :jm_init_1 jm_init :jm_initImageCache jm_initImageCache :types_jm_initImageCache_2 ["Any" "ImageCache" "INT" ]  :jm_initImageCache_2 jm_initImageCache :jm_add jm_add :types_jm_add_2 ["Any" "String" "BasicAnimationInterfaceFactoryInterface" ]  :jm_add_2 jm_add :jm_getBasicAnimationInterfaceFactoryInstance jm_getBasicAnimationInterfaceFactoryInstance :types_jm_getBasicAnimationInterfaceFactoryInstance_1 ["Any" "String" ]  :jm_getBasicAnimationInterfaceFactoryInstance_1 jm_getBasicAnimationInterfaceFactoryInstance :jm_getRectangle jm_getRectangle :types_jm_getRectangle_1 ["Any" "String" ]  :jm_getRectangle_1 jm_getRectangle :jm_addRectangle jm_addRectangle :types_jm_addRectangle_2 ["Any" "String" "Rectangle" ]  :jm_addRectangle_2 jm_addRectangle :jm_getRectangleArrayOfArrays jm_getRectangleArrayOfArrays :types_jm_getRectangleArrayOfArrays_1 ["Any" "String" ]  :jm_getRectangleArrayOfArrays_1 jm_getRectangleArrayOfArrays :jm_addRectangleArrayOfArrays jm_addRectangleArrayOfArrays :types_jm_addRectangleArrayOfArrays_2 ["Any" "String" "[" ]  :jm_addRectangleArrayOfArrays_2 jm_addRectangleArrayOfArrays :jm_isFeature jm_isFeature :jm_isFeature_0 jm_isFeature :jm_isLoadingLevel jm_isLoadingLevel :jm_isLoadingLevel_1 jm_isLoadingLevel :jm_toString jm_toString :jm_toString_0 jm_toString :jm_getHashtable jm_getHashtable :jm_getHashtable_0 jm_getHashtable :jm_getRectangleHashtable jm_getRectangleHashtable :jm_getRectangleHashtable_0 jm_getRectangleHashtable :jm_getRectangleArrayOfArraysHashtable jm_getRectangleArrayOfArraysHashtable :jm_getRectangleArrayOfArraysHashtable_0 jm_getRectangleArrayOfArraysHashtable :jm_setInitialized jm_setInitialized :jm_setInitialized_1 jm_setInitialized :jm_isInitialized jm_isInitialized :jm_isInitialized_0 jm_isInitialized})


