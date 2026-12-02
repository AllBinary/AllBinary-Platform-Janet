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
# package org.allbinary.game.score

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/io/ByteArrayOutputStream :as ByteArrayOutputStream)
(import ../../../../java/io/DataOutputStream :as DataOutputStream)
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(import ../../../../java/lang/Long :as Long)

# Java class HighScore
(var jproto nil)
(var jnew_4 nil)
(var jm_getId nil)
(var jm_getName nil)
(var jm_getScore nil)
(var jm_getAsBytes nil)
(var jm_getGameInfo nil)
(var jm_getScoreString nil)
(var jm_setName nil)
(var jm_toString nil)

    
(set jnew_4 (fn jnew_4 [_id _name _gameInfo _score]
    (var this (JR/constructorTable @{:jclass "HighScore" :jname "org.allbinary.game.score.HighScore" :f_id 0 :f_name nil :f_gameInfo nil :f_score 0 :f_scoreString nil} jproto))
    
    
    
    
    
        (set (this :f_id) _id)
        (set (this :f_name) _name)
        (set (this :f_gameInfo) _gameInfo)
        (set (this :f_score) _score)
        (set (this :f_scoreString) (JR/str (this :f_score)))
    this))
    
(set jm_getId (fn jm_getId [this]
        (this :f_id)))
    
(set jm_getName (fn jm_getName [this]
        (this :f_name)))
    
(set jm_getScore (fn jm_getScore [this]
        (this :f_score)))
    
(set jm_getAsBytes (fn jm_getAsBytes [this]
        (var _byteArrayOutputStream (ByteArrayOutputStream/jnew_0))
        (var _outputStream (DataOutputStream/jnew_1 _byteArrayOutputStream))
        (JR/invoke _outputStream :jm_writeUTF (JR/invoke this :jm_getName))
        (JR/invoke _outputStream :jm_writeLong (JR/invoke this :jm_getScore))
        (JR/invoke _byteArrayOutputStream :jm_toByteArray)))
    
(set jm_getGameInfo (fn jm_getGameInfo [this]
        (this :f_gameInfo)))
    
(set jm_getScoreString (fn jm_getScoreString [this]
        (this :f_scoreString)))
    
(set jm_setName (fn jm_setName [this _name]
        (set (this :f_name) _name)))
    
(set jm_toString (fn jm_toString [this]
        (var _commonSeps (CommonSeps/jm_getInstance))
        (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (this :f_name)) :jm_append (_commonSeps :f_COLON)) :jm_appendlong (this :f_score)) :jm_append (_commonSeps :f_FORWARD_SLASH)) :jm_append (this :f_scoreString)) :jm_toString)))

(set jproto @{:java-type "HighScore" :java-interfaces [] :jm_getId jm_getId :jm_getId_0 jm_getId :jm_getName jm_getName :jm_getName_0 jm_getName :jm_getScore jm_getScore :jm_getScore_0 jm_getScore :jm_getAsBytes jm_getAsBytes :jm_getAsBytes_0 jm_getAsBytes :jm_getGameInfo jm_getGameInfo :jm_getGameInfo_0 jm_getGameInfo :jm_getScoreString jm_getScoreString :jm_getScoreString_0 jm_getScoreString :jm_setName jm_setName :types_jm_setName_1 ["Any" "String" ]  :jm_setName_1 jm_setName :jm_toString jm_toString :jm_toString_0 jm_toString})


