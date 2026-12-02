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
# package org.allbinary.game.configuration.feature

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../java/util/Enumeration :as Enumeration)
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- EnumerationUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/EnumerationUtil" "jm_getInstance" args))
(defn- HashtableUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/HashtableUtil" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "./Features" "jm_getInstance" args))
(defn- Feature/jm_getInstance [& args] (JR/call jfile "./Feature" "jm_getInstance" args))
(defn- GameFeatureChoiceGroups/jm_getExclusiveInstance [& args] (JR/call jfile "./GameFeatureChoiceGroups" "jm_getExclusiveInstance" args))

# Java class GameFeatureUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_setDefault nil)
(var jm_updateMultiple nil)
(var jm_updateExclusiveForChoiceGroup nil)
(var jm_isExclusive nil)
(var jm_updateExclusive nil)
(var jm_updateExclusiveList nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameFeatureUtil" :jname "org.allbinary.game.configuration.feature.GameFeatureUtil" :f_logUtil nil :f_tsUtil nil :f_enumerationUtil nil :f_ON_GAME_FEATURE_CHANGE nil :f_GAME_FEATURE_CHANGED nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_tsUtil (TsUtil/jm_getInstance))
    (put this :f_enumerationUtil (EnumerationUtil/jm_getInstance))
    (put this :f_ON_GAME_FEATURE_CHANGE "onGameFeatureChange")
    (put this :f_GAME_FEATURE_CHANGED "Game Feature Changed: ")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_setDefault (fn jm_setDefault [this _choiceGroup]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _METHOD_NAME "setDefault")
        (var _SELECTED_ARRAY_RETURN "selectedArray_return[")
        (var _SELECTED_SEP "] = ")
        (var _selectedArray_return (JR/tagArray "Z" (array/new-filled (JR/invoke _choiceGroup :jm_size) false)))
        (var _total (JR/invoke _choiceGroup :jm_getSelectedFlags _selectedArray_return))
        (JR/invoke _stringBuffer :jm_append "Multiple Total Choices: ")
        (JR/invoke _stringBuffer :jm_appendint _total)
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this _METHOD_NAME)
        (var _features (Features/jm_getInstance))
        (do
            (var _index 0)
            (while (< _index (length _selectedArray_return))
                (do
            (var _isSelected (_selectedArray_return _index))
            (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
            (JR/invoke _stringBuffer :jm_append _SELECTED_ARRAY_RETURN)
            (JR/invoke _stringBuffer :jm_appendint _index)
            (JR/invoke _stringBuffer :jm_append _SELECTED_SEP)
            (JR/invoke _stringBuffer :jm_appendboolean _isSelected)
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this _METHOD_NAME)
            (var _selectedChoiceLabel (JR/invoke _choiceGroup :jm_getString _index))
            (var _gameFeature (Feature/jm_getInstance _selectedChoiceLabel))
            (if (JR/invoke _features :jm_isDefault _gameFeature)
                (do
                (JR/invoke _features :jm_add _gameFeature)
                (JR/invoke _choiceGroup :jm_setSelectedIndex _index true))
                (do
                (JR/invoke _features :jm_remove _gameFeature)
                (JR/invoke _choiceGroup :jm_setSelectedIndex _index false))))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_updateMultiple (fn jm_updateMultiple [this _choiceGroup]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _METHOD_NAME "updateMultiple")
        (var _SELECTED_ARRAY_RETURN "selectedArray_return[")
        (var _SELECTED_SEP "] = ")
        (var _selectedArray_return (JR/tagArray "Z" (array/new-filled (JR/invoke _choiceGroup :jm_size) false)))
        (var _total (JR/invoke _choiceGroup :jm_getSelectedFlags _selectedArray_return))
        (JR/invoke _stringBuffer :jm_append "Multiple Total Choices: ")
        (JR/invoke _stringBuffer :jm_appendint _total)
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this _METHOD_NAME)
        (var _features (Features/jm_getInstance))
        (do
            (var _index 0)
            (while (< _index (length _selectedArray_return))
                (do
            (var _isSelected (_selectedArray_return _index))
            (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
            (JR/invoke _stringBuffer :jm_append _SELECTED_ARRAY_RETURN)
            (JR/invoke _stringBuffer :jm_appendint _index)
            (JR/invoke _stringBuffer :jm_append _SELECTED_SEP)
            (JR/invoke _stringBuffer :jm_appendboolean _isSelected)
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this _METHOD_NAME)
            (var _selectedChoiceLabel (JR/invoke _choiceGroup :jm_getString _index))
            (var _gameFeature (Feature/jm_getInstance _selectedChoiceLabel))
            (if (and (not _isSelected) (JR/invoke _features :jm_isFeature _gameFeature))
                (do
                (JR/invoke _features :jm_remove _gameFeature))
                (if (and _isSelected (not (JR/invoke _features :jm_isFeature _gameFeature)))
                (do
                (JR/invoke _features :jm_add _gameFeature)))))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_updateExclusiveForChoiceGroup (fn jm_updateExclusiveForChoiceGroup [this _choiceGroup]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _METHOD_NAME "updateExclusive")
        (var _SELECTED_ARRAY_RETURN "selectedArray_return[")
        (var _SELECTED_SEP "] = ")
        (var _selectedArray_return (JR/tagArray "Z" (array/new-filled (JR/invoke _choiceGroup :jm_size) false)))
        (var _total (JR/invoke _choiceGroup :jm_getSelectedFlags _selectedArray_return))
        (JR/invoke _stringBuffer :jm_append "Exclusive Total Choices: 1==")
        (JR/invoke _stringBuffer :jm_appendint _total)
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this _METHOD_NAME)
        (do
            (var _index 0)
            (while (< _index (length _selectedArray_return))
                (do
            (var _isSelected (_selectedArray_return _index))
            (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
            (JR/invoke _stringBuffer :jm_append _SELECTED_ARRAY_RETURN)
            (JR/invoke _stringBuffer :jm_appendint _index)
            (JR/invoke _stringBuffer :jm_append _SELECTED_SEP)
            (JR/invoke _stringBuffer :jm_appendboolean _isSelected)
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this _METHOD_NAME)
            (if _isSelected
                (do
                (var _selectedChoiceLabel (JR/invoke _choiceGroup :jm_getString _index))
                (JR/invoke this :jm_updateExclusive _selectedChoiceLabel))))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_isExclusive (fn jm_isExclusive [this _itemLabel]
    (label jreturn
        (var _enumeration (JR/invoke (JR/invoke (GameFeatureChoiceGroups/jm_getExclusiveInstance) :jm_get) :jm_keys))
        (var _name nil)
        (do
            (while (JR/invoke (this :f_enumerationUtil) :jm_hasMoreElements _enumeration)
                (do
            (set _name (JR/invoke (this :f_enumerationUtil) :jm_nextElement _enumeration))
            (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo _itemLabel _name) 0)
                (do
                (return jreturn true))))))
        (return jreturn false))))
    
(set jm_updateExclusive (fn jm_updateExclusive [this _selectedChoiceLabel]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((CommonLabels/jm_getInstance) :f_ITEM_LABEL)) :jm_append _selectedChoiceLabel) :jm_toString) this "updateExclusive")
        (var _gameFeature (Feature/jm_getInstance _selectedChoiceLabel))
        (var _hashtable (JR/invoke (GameFeatureChoiceGroups/jm_getExclusiveInstance) :jm_get))
        (var _objectArray (JR/invoke (HashtableUtil/jm_getInstance) :jm_getKeysAsArray _hashtable))
        (var _basicArrayList nil)
        (var _anyType nil)
        (var _size (length _objectArray))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _anyType (_objectArray _index))
            (set _basicArrayList (JR/invoke _hashtable :jm_get _anyType))
            (JR/invoke this :jm_updateExclusiveList _gameFeature _basicArrayList))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_updateExclusiveList (fn jm_updateExclusiveList [this _gameFeature _list]
        (if (JR/invoke _list :jm_contains _gameFeature)
            (do
            (var _features (Features/jm_getInstance))
            (var _addIndex (JR/invoke _list :jm_indexOf _gameFeature))
            (var _size (JR/invoke _list :jm_size))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (if (not= _addIndex _index)
                    (do
                    (JR/invoke _features :jm_remove ((_list :f_objectArray) _index)))
                    (do
                    (JR/invoke _features :jm_add ((_list :f_objectArray) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))))))

(set jproto @{:java-type "GameFeatureUtil" :java-interfaces [] :jm_setDefault jm_setDefault :types_jm_setDefault_1 ["Any" "ChoiceGroup" ]  :jm_setDefault_1 jm_setDefault :jm_updateMultiple jm_updateMultiple :types_jm_updateMultiple_1 ["Any" "ChoiceGroup" ]  :jm_updateMultiple_1 jm_updateMultiple :jm_updateExclusiveForChoiceGroup jm_updateExclusiveForChoiceGroup :types_jm_updateExclusiveForChoiceGroup_1 ["Any" "ChoiceGroup" ]  :jm_updateExclusiveForChoiceGroup_1 jm_updateExclusiveForChoiceGroup :jm_isExclusive jm_isExclusive :types_jm_isExclusive_1 ["Any" "String" ]  :jm_isExclusive_1 jm_isExclusive :jm_updateExclusive jm_updateExclusive :types_jm_updateExclusive_1 ["Any" "String" ]  :jm_updateExclusive_1 jm_updateExclusive :jm_updateExclusiveList jm_updateExclusiveList :types_jm_updateExclusiveList_2 ["Any" "Feature" "BasicArrayList" ]  :jm_updateExclusiveList_2 jm_updateExclusiveList})


