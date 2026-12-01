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
# package org.allbinary.logic.communication.xmlrpc

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- MyRandomFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/rand/MyRandomFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- NullXmlRpcHandler/jstatic_NULL_XML_RPC_HANDLER [& args] (JR/call jfile "../../../../../org/apache/xmlrpc/NullXmlRpcHandler" "jstatic_NULL_XML_RPC_HANDLER" args))

# Java class XmlRpcAbeClient
(var jproto nil)
(var jcell_isOnline :jnone)
(var jstatic_isOnline nil)
(var jsetstatic_isOnline nil)
(var jnew_2 nil)
(var jm_get nil)
(var jm_tryAnother nil)
(var jm_getClientInfo nil)
(var jm_getClient nil)
(var jm_setClient nil)
(var jm_getServer nil)
(var jm_setServer nil)
(var jm_getStart nil)
(var jm_setStart nil)
(var jm_getMaxServers nil)
(var jm_setMaxServers nil)
(var jm_isIsDone nil)
(var jm_setIsDone nil)
(var jm_getRemoteMethod nil)

(set jstatic_isOnline (fn jstatic_isOnline []
  (when (= jcell_isOnline :jnone) (set jcell_isOnline true))
  jcell_isOnline))
(set jsetstatic_isOnline (fn jsetstatic_isOnline [value] (set jcell_isOnline value)))

    
(set jnew_2 (fn jnew_2 [_clientInfo _remoteMethod]
    (var this (table/setproto @{:jclass "XmlRpcAbeClient" :f_logUtil nil :f_commonStrings nil :f_remoteMethod nil :f_clientInfo nil :f_client nil :f_server 0 :f_start 0 :f_maxServers 0 :f_isDone false :f_START_SERVER nil :f_TRYING nil :f_SEP nil :f_CLIENT_INFO nil :f_RESULT nil :f_INVALID nil :f_EXCEPTION_IN_CLIENT nil :f_SERVER_REPORTED_ERROR nil :f_UNKNOWN_ERROR nil :f_TRYING_OTHER_SERVERS nil :f_HOST_NOT_RESOLVED_MSG nil :f_HOST_NOT_RESOLVED nil :f_myRandomFactory nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    
    
    (put this :f_client (NullXmlRpcHandler/jstatic_NULL_XML_RPC_HANDLER))
    
    
    
    
    (put this :f_START_SERVER "Start With Server #")
    (put this :f_TRYING "Trying Server #")
    (put this :f_SEP ((CommonLabels/jm_getInstance) :f_COLON_SEP))
    (put this :f_CLIENT_INFO "Client Info: \n")
    (put this :f_RESULT (JR/i32 (+ ((CommonLabels/jm_getInstance) :f_RESULT_) ((CommonSeps/jm_getInstance) :f_NEW_LINE))))
    (put this :f_INVALID "License data is Invalid Trying Other Servers")
    (put this :f_EXCEPTION_IN_CLIENT "Exception in client")
    (put this :f_SERVER_REPORTED_ERROR "Server reported error")
    (put this :f_UNKNOWN_ERROR "Unknown License Retrieval Failure")
    (put this :f_TRYING_OTHER_SERVERS "IOException Trying Other Servers")
    (put this :f_HOST_NOT_RESOLVED_MSG "Not Trying Again Since Host Unresolved")
    (put this :f_HOST_NOT_RESOLVED "Host is unresolved")
    (put this :f_myRandomFactory (MyRandomFactory/jm_getInstance))
        (set (this :f_remoteMethod) _remoteMethod)
        (set (this :f_clientInfo) _clientInfo)
        (if (> (:jm_getNumberOfLicenseServers _clientInfo) 1)
            (do
            (set (this :f_maxServers) (JR/i32 (- (:jm_getNumberOfLicenseServers _clientInfo) 2)))
            (set (this :f_start) (JR/i32 (+ (:jm_getAbsoluteNextInt (this :f_myRandomFactory) (this :f_maxServers)) 1))))
            (if (= (:jm_getNumberOfLicenseServers _clientInfo) 1)
            (do
            (set (this :f_maxServers) 0)
            (set (this :f_start) 0))))
        (set (this :f_isDone) false)
        (set (this :f_server) (this :f_start))
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (this :f_START_SERVER))
        (:jm_appendint _stringBuffer (:jm_getServer this))
        (:jm_append _stringBuffer (this :f_SEP))
        (:jm_append _stringBuffer (:jm_getLicenseServer _clientInfo (:jm_getServer this)))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this ((this :f_commonStrings) :f_CONSTRUCTOR))
    this))
    
(set jm_get (fn jm_get [this _anyType]
    (label jreturn
        (ForcedLogUtil/jm_log ((this :f_commonStrings) :f_NOT_IMPLEMENTED) this)
        (return jreturn ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))))
    
(set jm_tryAnother (fn jm_tryAnother [this _anyType]
    (label jreturn
        (if (< (:jm_getServer this) (:jm_getMaxServers this))
            (do
            (:jm_setServer this (JR/i32 (+ (:jm_getServer this) 1))))
            (do
            (:jm_setServer this 0)))
        (if (and (not= (:jm_getServer this) (:jm_getStart this)) (not (:jm_isIsDone this)))
            (do
            (return jreturn (:jm_get this _anyType)))
            (do
            (:jm_setIsDone this true)))
        (error (JR/newException "Exception" "Tried All Servers But Still Failed")))))
    
(set jm_getClientInfo (fn jm_getClientInfo [this]
    (label jreturn
        (return jreturn (this :f_clientInfo)))))
    
(set jm_getClient (fn jm_getClient [this]
    (label jreturn
        (return jreturn (this :f_client)))))
    
(set jm_setClient (fn jm_setClient [this _client]
        (set (this :f_client) _client)))
    
(set jm_getServer (fn jm_getServer [this]
    (label jreturn
        (return jreturn (this :f_server)))))
    
(set jm_setServer (fn jm_setServer [this _server]
        (set (this :f_server) _server)))
    
(set jm_getStart (fn jm_getStart [this]
    (label jreturn
        (return jreturn (this :f_start)))))
    
(set jm_setStart (fn jm_setStart [this _start]
        (set (this :f_start) _start)))
    
(set jm_getMaxServers (fn jm_getMaxServers [this]
    (label jreturn
        (return jreturn (this :f_maxServers)))))
    
(set jm_setMaxServers (fn jm_setMaxServers [this _maxServers]
        (set (this :f_maxServers) _maxServers)))
    
(set jm_isIsDone (fn jm_isIsDone [this]
    (label jreturn
        (return jreturn (this :f_isDone)))))
    
(set jm_setIsDone (fn jm_setIsDone [this _isDone]
        (set (this :f_isDone) _isDone)))
    
(set jm_getRemoteMethod (fn jm_getRemoteMethod [this]
    (label jreturn
        (return jreturn (this :f_remoteMethod)))))

(set jproto @{:jm_get jm_get :jm_tryAnother jm_tryAnother :jm_getClientInfo jm_getClientInfo :jm_getClient jm_getClient :jm_setClient jm_setClient :jm_getServer jm_getServer :jm_setServer jm_setServer :jm_getStart jm_getStart :jm_setStart jm_setStart :jm_getMaxServers jm_getMaxServers :jm_setMaxServers jm_setMaxServers :jm_isIsDone jm_isIsDone :jm_setIsDone jm_setIsDone :jm_getRemoteMethod jm_getRemoteMethod})


