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
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ../../../../../java/lang/Math :as Math)
(defn- CommonButtons/jm_getInstance [& args] (JR/call jfile "./CommonButtons" "jm_getInstance" args))

# Java class TouchButtonLocationHelper
(var jproto nil)
(var jnew_0 nil)
(var jm_getTotalColumns nil)
(var jm_getTotalRows nil)
(var jm_getColumnsRemainder nil)
(var jm_getRowsRemainder nil)
(var jm_getColumnsRemainderHalf nil)
(var jm_getRowsRemainderHalf nil)
(var jm_toString nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "TouchButtonLocationHelper" :jname "org.allbinary.input.motion.button.TouchButtonLocationHelper" :f_totalColumns 0 :f_totalRows 0 :f_columnsRemainder 0 :f_rowsRemainder 0 :f_columnsRemainderHalf 0 :f_rowsRemainderHalf 0} jproto))
    
    
    
    
    
    
        (var _buttonSize ((CommonButtons/jm_getInstance) :f_STANDARD_BUTTON_SIZE))
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (set (this :f_totalColumns) (math/round (/ (JR/invoke _displayInfo :jm_getLastWidth) _buttonSize)))
        (set (this :f_totalRows) (math/round (/ (JR/invoke _displayInfo :jm_getLastHeight) _buttonSize)))
        (set (this :f_columnsRemainder) (% (JR/invoke _displayInfo :jm_getLastWidth) _buttonSize))
        (set (this :f_columnsRemainderHalf) (brshift (this :f_columnsRemainder) 1))
        (set (this :f_rowsRemainder) (% (JR/invoke _displayInfo :jm_getLastHeight) _buttonSize))
        (set (this :f_rowsRemainderHalf) (brshift (this :f_rowsRemainder) 1))
    this))
    
(set jm_getTotalColumns (fn jm_getTotalColumns [this]
        (this :f_totalColumns)))
    
(set jm_getTotalRows (fn jm_getTotalRows [this]
        (this :f_totalRows)))
    
(set jm_getColumnsRemainder (fn jm_getColumnsRemainder [this]
        (this :f_columnsRemainder)))
    
(set jm_getRowsRemainder (fn jm_getRowsRemainder [this]
        (this :f_rowsRemainder)))
    
(set jm_getColumnsRemainderHalf (fn jm_getColumnsRemainderHalf [this]
        (this :f_columnsRemainderHalf)))
    
(set jm_getRowsRemainderHalf (fn jm_getRowsRemainderHalf [this]
        (this :f_rowsRemainderHalf)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "totalColumns: ")
        (JR/invoke _stringBuffer :jm_appendint (this :f_totalColumns))
        (JR/invoke _stringBuffer :jm_append " totalRows: ")
        (JR/invoke _stringBuffer :jm_appendint (this :f_totalRows))
        (JR/invoke _stringBuffer :jm_append " columnsRemainder: ")
        (JR/invoke _stringBuffer :jm_appendint (this :f_columnsRemainder))
        (JR/invoke _stringBuffer :jm_append " rowsRemainder: ")
        (JR/invoke _stringBuffer :jm_appendint (this :f_rowsRemainder))
        (JR/invoke _stringBuffer :jm_append " columnsRemainderHalf: ")
        (JR/invoke _stringBuffer :jm_appendint (this :f_columnsRemainderHalf))
        (JR/invoke _stringBuffer :jm_append " rowsRemainderHalf: ")
        (JR/invoke _stringBuffer :jm_appendint (this :f_rowsRemainderHalf))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "TouchButtonLocationHelper" :java-interfaces [] :jm_getTotalColumns jm_getTotalColumns :jm_getTotalColumns_0 jm_getTotalColumns :jm_getTotalRows jm_getTotalRows :jm_getTotalRows_0 jm_getTotalRows :jm_getColumnsRemainder jm_getColumnsRemainder :jm_getColumnsRemainder_0 jm_getColumnsRemainder :jm_getRowsRemainder jm_getRowsRemainder :jm_getRowsRemainder_0 jm_getRowsRemainder :jm_getColumnsRemainderHalf jm_getColumnsRemainderHalf :jm_getColumnsRemainderHalf_0 jm_getColumnsRemainderHalf :jm_getRowsRemainderHalf jm_getRowsRemainderHalf :jm_getRowsRemainderHalf_0 jm_getRowsRemainderHalf :jm_toString jm_toString :jm_toString_0 jm_toString})


