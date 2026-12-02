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
# package org.allbinary.game.resource

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GraphicsFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- ResourceLoadingLevelFactory/jm_getInstance [& args] (JR/call jfile "./ResourceLoadingLevelFactory" "jm_getInstance" args))

# Java class FeaturedResourceFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_clear nil)
(var jm_add nil)
(var jm_getList nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "FeaturedResourceFactory" :jname "org.allbinary.game.resource.FeaturedResourceFactory" :f_logUtil nil :f_list nil :f_commonStrings nil :f_ANIMATION_FEATURES nil :f_IMAGE_LABEL nil :f_IMAGE_GRAPHICS_ARRAY nil :f_IMAGE_GRAPHICS_ROTATION nil :f_SPRITE_QUARTER nil :f_SPRITE_FULL nil :f_IS_LOADING_LEVEL_LABEL nil :f_IS_FEATURE nil :f_GAME_FEATURE_CONTROLLED nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_list (BasicArrayListD/jnew_0))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_ANIMATION_FEATURES "Animation Features: Vector: ")
    (put this :f_IMAGE_LABEL " Image: ")
    (put this :f_IMAGE_GRAPHICS_ARRAY "Image Array: ")
    (put this :f_IMAGE_GRAPHICS_ROTATION "Image Rotate: ")
    (put this :f_SPRITE_QUARTER " Sprite Quarter: ")
    (put this :f_SPRITE_FULL " Sprite Full: ")
    (put this :f_IS_LOADING_LEVEL_LABEL " isLoadingLevel ")
    (put this :f_IS_FEATURE " isFeature: ")
    (put this :f_GAME_FEATURE_CONTROLLED "GameFeatureControlledInterface: ")
    this))
    
(set jm_init (fn jm_init [this _level]
        (var _size (JR/invoke (this :f_list) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (var _featureInterface (((this :f_list) :f_objectArray) _index))
            (var _isLoadingLevel (JR/invoke _featureInterface :jm_isLoadingLevel _level))
            (var _isFeature (JR/invoke _featureInterface :jm_isFeature))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (this :f_GAME_FEATURE_CONTROLLED)) :jm_append (JR/invoke _featureInterface :jm_toString)) :jm_append (this :f_IS_LOADING_LEVEL_LABEL)) :jm_append (JR/invoke (ResourceLoadingLevelFactory/jm_getInstance) :jm_getLevelString _level)) :jm_append ((CommonSeps/jm_getInstance) :f_COLON_SEP)) :jm_appendboolean _isLoadingLevel) :jm_append (this :f_IS_FEATURE)) :jm_appendboolean _isFeature) :jm_toString) this ((this :f_commonStrings) :f_INIT))
            (if (and _isLoadingLevel _isFeature)
                (do
                (JR/invoke _featureInterface :jm_init _level))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _features (Features/jm_getInstance))
        (var _graphicsFeatureFactory (GraphicsFeatureFactory/jm_getInstance))
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (this :f_ANIMATION_FEATURES))
        (JR/invoke _stringBuffer :jm_appendboolean (JR/invoke _features :jm_isFeature (_graphicsFeatureFactory :f_VECTOR_GRAPHICS)))
        (JR/invoke _stringBuffer :jm_append (this :f_IMAGE_LABEL))
        (JR/invoke _stringBuffer :jm_appendboolean (JR/invoke _features :jm_isFeature (_graphicsFeatureFactory :f_IMAGE_GRAPHICS)))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this ((this :f_commonStrings) :f_INIT))
        (if (JR/invoke _features :jm_isFeature (_graphicsFeatureFactory :f_IMAGE_GRAPHICS))
            (do
            (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
            (JR/invoke _stringBuffer :jm_append (this :f_IMAGE_GRAPHICS_ARRAY))
            (JR/invoke _stringBuffer :jm_appendboolean (JR/invoke _features :jm_isFeature (_graphicsFeatureFactory :f_IMAGE_TO_ARRAY_GRAPHICS)))
            (JR/invoke _stringBuffer :jm_append (this :f_IMAGE_GRAPHICS_ROTATION))
            (JR/invoke _stringBuffer :jm_appendboolean (JR/invoke _features :jm_isFeature (_graphicsFeatureFactory :f_IMAGE_TO_ARRAY_GRAPHICS)))
            (JR/invoke _stringBuffer :jm_append (this :f_SPRITE_QUARTER))
            (JR/invoke _stringBuffer :jm_appendboolean (JR/invoke _features :jm_isFeature (_graphicsFeatureFactory :f_SPRITE_QUARTER_ROTATION_GRAPHICS)))
            (JR/invoke _stringBuffer :jm_append (this :f_SPRITE_FULL))
            (JR/invoke _stringBuffer :jm_appendboolean (JR/invoke _features :jm_isFeature (_graphicsFeatureFactory :f_SPRITE_FULL_GRAPHICS)))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this ((this :f_commonStrings) :f_INIT))))))
    
(set jm_clear (fn jm_clear [this]
        (JR/invoke (this :f_list) :jm_clear)))
    
(set jm_add (fn jm_add [this _featureInterface]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((CommonLabels/jm_getInstance) :f_START_LABEL)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _featureInterface)) :jm_toString) this ((this :f_commonStrings) :f_ADD))
        (JR/invoke (this :f_list) :jm_add _featureInterface)))
    
(set jm_getList (fn jm_getList [this]
        (this :f_list)))

(set jproto @{:java-type "FeaturedResourceFactory" :java-interfaces [] :jm_init jm_init :jm_init_1 jm_init :jm_clear jm_clear :jm_clear_0 jm_clear :jm_add jm_add :types_jm_add_1 ["Any" "GameFeatureControlledInterface" ]  :jm_add_1 jm_add :jm_getList jm_getList :jm_getList_0 jm_getList})


