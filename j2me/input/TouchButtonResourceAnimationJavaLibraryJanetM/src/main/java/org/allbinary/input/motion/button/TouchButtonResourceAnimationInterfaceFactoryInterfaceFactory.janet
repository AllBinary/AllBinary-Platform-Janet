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
# package org.allbinary.input.motion.button

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehaviorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/animation/AnimationBehaviorFactory" "jm_getInstance" args))
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- OneRowSpriteIndexedAnimationFactory/jm_createFactory [& args] (JR/call jfile "../../../../../org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory" "jm_createFactory" args))
(import ../../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory :as BaseResourceAnimationInterfaceFactoryInterfaceFactory)
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- ResourceLoadingLevelFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" "jm_getInstance" args))
(defn- ProgressCanvasFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- ImageCacheFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- OperatingSystemFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/os/OperatingSystemFactory" "jm_getInstance" args))
(defn- ImageCompleteUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/image/ImageCompleteUtil" "jm_getInstance" args))
(defn- TouchButtonBlankResource/jm_getInstance [& args] (JR/call jfile "./TouchButtonBlankResource" "jm_getInstance" args))
(defn- TouchButtonGenericActionResource/jm_getInstance [& args] (JR/call jfile "./TouchButtonGenericActionResource" "jm_getInstance" args))
(defn- TouchButtonStartResource/jm_getInstance [& args] (JR/call jfile "./TouchButtonStartResource" "jm_getInstance" args))
(defn- TouchButtonUpResource/jm_getInstance [& args] (JR/call jfile "./TouchButtonUpResource" "jm_getInstance" args))
(defn- TouchButtonDownResource/jm_getInstance [& args] (JR/call jfile "./TouchButtonDownResource" "jm_getInstance" args))
(defn- TouchButtonTurnLeftResource/jm_getInstance [& args] (JR/call jfile "./TouchButtonTurnLeftResource" "jm_getInstance" args))
(defn- TouchButtonTurnRightResource/jm_getInstance [& args] (JR/call jfile "./TouchButtonTurnRightResource" "jm_getInstance" args))
(defn- TouchButtonStrafeLeftResource/jm_getInstance [& args] (JR/call jfile "./TouchButtonStrafeLeftResource" "jm_getInstance" args))
(defn- TouchButtonStrafeRightResource/jm_getInstance [& args] (JR/call jfile "./TouchButtonStrafeRightResource" "jm_getInstance" args))

# Java class TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
(var jproto nil)
(var jnew_1 nil)
(var jm_createFactory nil)
(var jm_init nil)
(var jm_initImageCache nil)
(var jm_isLoadingLevel nil)
(var jm_isFeature nil)

    
(set jm_createFactory (fn jm_createFactory []
        (jnew_1 "TouchButton Animations")))
    
(set jnew_1 (fn jnew_1 [_name]
    (var this (JR/constructorTable @{:jclass "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory" :jname "org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory"} jproto))
        (JR/initReceiver this BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto BaseResourceAnimationInterfaceFactoryInterfaceFactory/jnew_4 _name (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable) (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable) (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable))
    this))
    
(set jm_init (fn jm_init [this _level]
        (JR/invoke this :jm_initImageCache (ImageCacheFactory/jm_getInstance) _level)))
    
(set jm_initImageCache (fn jm_initImageCache [this _imageCache _level]
        (if (JR/invoke this :jm_isInitialized)
            (do
            (break)))
        (var _portion 140)
        (var _loadingString (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/invoke this :jm_toString)) :jm_append " Loading: ") :jm_toString))
        (var _index 0)
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (JR/invoke _progressCanvas :jm_addPortion _portion _loadingString (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
        (var _touchButtonBlankResource (TouchButtonBlankResource/jm_getInstance))
        (var _touchButtonGenericActionResource (TouchButtonGenericActionResource/jm_getInstance))
        (var _touchButtonStartResource (TouchButtonStartResource/jm_getInstance))
        (var _touchButtonUpResource (TouchButtonUpResource/jm_getInstance))
        (var _touchButtonDownResource (TouchButtonDownResource/jm_getInstance))
        (var _touchButtonTurnLeftResource (TouchButtonTurnLeftResource/jm_getInstance))
        (var _touchButtonTurnRightResource (TouchButtonTurnRightResource/jm_getInstance))
        (var _touchButtonStrafeLeftResource (TouchButtonStrafeLeftResource/jm_getInstance))
        (var _touchButtonStrafeRightResource (TouchButtonStrafeRightResource/jm_getInstance))
        (var _touchButtonBlankResourceImage (JR/invoke _imageCache :jm_getWithKey (_touchButtonBlankResource :f_RESOURCE)))
        (var _touchButtonGenericActionResourceImage (JR/invoke _imageCache :jm_getWithKey (_touchButtonGenericActionResource :f_RESOURCE)))
        (var _touchButtonStartResourceImage (JR/invoke _imageCache :jm_getWithKey (_touchButtonStartResource :f_RESOURCE)))
        (var _touchButtonUpResourceImage (JR/invoke _imageCache :jm_getWithKey (_touchButtonUpResource :f_RESOURCE)))
        (var _touchButtonDownResourceImage (JR/invoke _imageCache :jm_getWithKey (_touchButtonDownResource :f_RESOURCE)))
        (var _touchButtonTurnLeftResourceImage (JR/invoke _imageCache :jm_getWithKey (_touchButtonTurnLeftResource :f_RESOURCE)))
        (var _touchButtonTurnRightResourceImage (JR/invoke _imageCache :jm_getWithKey (_touchButtonTurnRightResource :f_RESOURCE)))
        (var _touchButtonStrafeLeftResourceImage (JR/invoke _imageCache :jm_getWithKey (_touchButtonStrafeLeftResource :f_RESOURCE)))
        (var _touchButtonStrafeRightResourceImage (JR/invoke _imageCache :jm_getWithKey (_touchButtonStrafeRightResource :f_RESOURCE)))
        (var _nullAnimationFactory (NullAnimationFactory/jm_getFactoryInstance))
        (if (JR/invoke (JR/invoke (OperatingSystemFactory/jm_getInstance) :jm_getOperatingSystemInstance) :jm_isOverScan)
            (do
            (JR/invoke _imageCache :jm_getWithKey ((TouchButtonStartResource/jm_getInstance) :f_HINT))))
        (JR/invoke _progressCanvas :jm_addPortion _portion _loadingString (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
        (var _imageCompleteUtil (ImageCompleteUtil/jm_getInstance))
        (JR/invoke _progressCanvas :jm_addPortion _portion _loadingString (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
        (JR/invoke _imageCompleteUtil :jm_waitForImage _touchButtonBlankResourceImage (_touchButtonBlankResource :f_RESOURCE))
        (JR/invoke this :jm_add (_touchButtonBlankResource :f_RESOURCE) (OneRowSpriteIndexedAnimationFactory/jm_createFactory _touchButtonBlankResourceImage (AnimationBehaviorFactory/jm_getInstance)))
        (JR/invoke this :jm_add (_touchButtonBlankResource :f_HINT) _nullAnimationFactory)
        (JR/invoke _progressCanvas :jm_addPortion _portion _loadingString (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
        (JR/invoke _imageCompleteUtil :jm_waitForImage _touchButtonGenericActionResourceImage (_touchButtonGenericActionResource :f_RESOURCE))
        (JR/invoke this :jm_add (_touchButtonGenericActionResource :f_RESOURCE) (OneRowSpriteIndexedAnimationFactory/jm_createFactory _touchButtonGenericActionResourceImage (AnimationBehaviorFactory/jm_getInstance)))
        (JR/invoke this :jm_add (_touchButtonGenericActionResource :f_HINT) _nullAnimationFactory)
        (JR/invoke _progressCanvas :jm_addPortion _portion _loadingString (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
        (JR/invoke _imageCompleteUtil :jm_waitForImage _touchButtonStartResourceImage (_touchButtonStartResource :f_RESOURCE))
        (JR/invoke this :jm_add (_touchButtonStartResource :f_RESOURCE) (OneRowSpriteIndexedAnimationFactory/jm_createFactory _touchButtonStartResourceImage (AnimationBehaviorFactory/jm_getInstance)))
        (JR/invoke _progressCanvas :jm_addPortion _portion _loadingString (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
        (JR/invoke _imageCompleteUtil :jm_waitForImage _touchButtonUpResourceImage (_touchButtonUpResource :f_RESOURCE))
        (JR/invoke this :jm_add (_touchButtonUpResource :f_RESOURCE) (OneRowSpriteIndexedAnimationFactory/jm_createFactory _touchButtonUpResourceImage (AnimationBehaviorFactory/jm_getInstance)))
        (JR/invoke this :jm_add (_touchButtonUpResource :f_HINT) _nullAnimationFactory)
        (JR/invoke _progressCanvas :jm_addPortion _portion _loadingString (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
        (JR/invoke _imageCompleteUtil :jm_waitForImage _touchButtonDownResourceImage (_touchButtonDownResource :f_RESOURCE))
        (JR/invoke this :jm_add (_touchButtonDownResource :f_RESOURCE) (OneRowSpriteIndexedAnimationFactory/jm_createFactory _touchButtonDownResourceImage (AnimationBehaviorFactory/jm_getInstance)))
        (JR/invoke this :jm_add (_touchButtonDownResource :f_HINT) _nullAnimationFactory)
        (JR/invoke _progressCanvas :jm_addPortion _portion _loadingString (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
        (JR/invoke _imageCompleteUtil :jm_waitForImage _touchButtonTurnLeftResourceImage (_touchButtonTurnLeftResource :f_RESOURCE))
        (JR/invoke this :jm_add (_touchButtonTurnLeftResource :f_RESOURCE) (OneRowSpriteIndexedAnimationFactory/jm_createFactory _touchButtonTurnLeftResourceImage (AnimationBehaviorFactory/jm_getInstance)))
        (JR/invoke this :jm_add (_touchButtonTurnLeftResource :f_HINT) _nullAnimationFactory)
        (JR/invoke _progressCanvas :jm_addPortion _portion _loadingString (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
        (JR/invoke _imageCompleteUtil :jm_waitForImage _touchButtonTurnRightResourceImage (_touchButtonTurnRightResource :f_RESOURCE))
        (JR/invoke this :jm_add (_touchButtonTurnRightResource :f_RESOURCE) (OneRowSpriteIndexedAnimationFactory/jm_createFactory _touchButtonTurnRightResourceImage (AnimationBehaviorFactory/jm_getInstance)))
        (JR/invoke this :jm_add (_touchButtonTurnRightResource :f_HINT) _nullAnimationFactory)
        (JR/invoke _progressCanvas :jm_addPortion _portion _loadingString (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
        (JR/invoke _imageCompleteUtil :jm_waitForImage _touchButtonStrafeLeftResourceImage (_touchButtonStrafeLeftResource :f_RESOURCE))
        (JR/invoke this :jm_add (_touchButtonStrafeLeftResource :f_RESOURCE) (OneRowSpriteIndexedAnimationFactory/jm_createFactory _touchButtonStrafeLeftResourceImage (AnimationBehaviorFactory/jm_getInstance)))
        (JR/invoke this :jm_add (_touchButtonStrafeLeftResource :f_HINT) _nullAnimationFactory)
        (JR/invoke _progressCanvas :jm_addPortion _portion _loadingString (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
        (JR/invoke _imageCompleteUtil :jm_waitForImage _touchButtonStrafeRightResourceImage (_touchButtonStrafeRightResource :f_RESOURCE))
        (JR/invoke this :jm_add (_touchButtonStrafeRightResource :f_RESOURCE) (OneRowSpriteIndexedAnimationFactory/jm_createFactory _touchButtonStrafeRightResourceImage (AnimationBehaviorFactory/jm_getInstance)))
        (JR/invoke this :jm_add (_touchButtonStrafeRightResource :f_HINT) _nullAnimationFactory)
        (if (JR/invoke (JR/invoke (OperatingSystemFactory/jm_getInstance) :jm_getOperatingSystemInstance) :jm_isOverScan)
            (do
            (var _touchButtonStartHintResource (JR/invoke _imageCache :jm_getWithKey ((TouchButtonStartResource/jm_getInstance) :f_HINT)))
            (JR/invoke this :jm_add (_touchButtonStartResource :f_HINT) (OneRowSpriteIndexedAnimationFactory/jm_createFactory _touchButtonStartHintResource (AnimationBehaviorFactory/jm_getInstance))))
            (do
            (JR/invoke this :jm_add (_touchButtonStartResource :f_HINT) _nullAnimationFactory)))
        (JR/invokeFrom BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_init _level)))
    
(set jm_isLoadingLevel (fn jm_isLoadingLevel [this _level]
        (var _resourceLoadingLevelFactory (ResourceLoadingLevelFactory/jm_getInstance))
        (if (= _level (JR/invoke (_resourceLoadingLevelFactory :f_LOAD_TOUCH) :jm_getLevel))
            (do
            (break true))
            (do
            (break (JR/invokeFrom BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_isLoadingLevel _level))))))
    
(set jm_isFeature (fn jm_isFeature [this]
        (if (not (JR/invoke (Features/jm_getInstance) :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL)))
            (do
            (break true))
            (do
            (break false)))))

(set jproto (table/setproto @{:java-type "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory" :java-interfaces [] :jm_init jm_init :jm_init_1 jm_init :jm_initImageCache jm_initImageCache :types_jm_initImageCache_2 ["Any" "ImageCache" "INT" ]  :jm_initImageCache_2 jm_initImageCache :jm_isLoadingLevel jm_isLoadingLevel :jm_isLoadingLevel_1 jm_isLoadingLevel :jm_isFeature jm_isFeature :jm_isFeature_0 jm_isFeature} BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto))


