//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#ifdef __cplusplus
extern "C" {
#endif

    extern SV * 
    _TreeViewObjectResults_new();

    extern SV * 
    _TreeViewObjectResults_delete(
        SV * svTreeViewObjectResults);

    extern SV * 
    _TreeViewObjectResults_SetProperty(
        SV * svTreeViewObjectResults,
        SV * svPropertyName,
        SV * svPropertyValue);

    extern SV * 
    _TreeViewObjectResults_GetProperty(
        SV * svTreeViewObjectResults,
        SV * svPropertyName);

    extern SV * 
    _TreeViewObjectResults_GetNumberOfProperties(
        SV * svTreeViewObjectResults);

    extern SV * 
    _TreeViewObjectResults_GetPropertyName(
        SV * svTreeViewObjectResults,
        SV * svIndex);

    extern SV * 
    _TreeViewObjectResults_SetEventProperties(
        SV * svTreeViewObjectResults,
        SV * svEventCode,
        SV * svEventMsgArguments);

    extern AV * 
    _TreeViewObjectResults_GetEventProperties(
        SV * svTreeViewObjectResults);

    extern SV * 
    _TreeViewObjectResults_SetDatastreamProperty(
        SV * svTreeViewObjectResults,
        SV * svDatastreamName,
        SV * svPropertyName,
        SV * svPropertyValue);

    extern SV * 
    _TreeViewObjectResults_GetDatastreamProperty(
        SV * svTreeViewObjectResults,
        SV * svDatastreamName,
        SV * svPropertyName);

    extern SV * 
    _TreeViewObjectResults_SetDatastreamProperties(
        SV * svTreeViewObjectResults,
        SV * svDatastreamName,
        SV * svLegendInstance,
        SV * svValue,
        SV * svIsBaseline,
        SV * svEventCode,
        SV * svEventMsgArguments);

    extern SV * 
    _TreeViewObjectResults_SetDatastreamToUndefined(
        SV * svTreeViewObjectResults,
        SV * svDatastreamName);

    extern SV * 
    _TreeViewObjectResults_GetNumberOfDatastreams(
        SV * svTreeViewObjectResults);

    extern SV * 
    _TreeViewObjectResults_GetDatastreamName(
        SV * svTreeViewObjectResults,
        SV * svIndex);

    extern SV * 
    _TreeViewObjectResults_GetNumberOfDatastreamProperties(
        SV * svTreeViewObjectResults,
        SV * svDatastreamName);

    extern SV * 
    _TreeViewObjectResults_GetDatastreamPropertyName(
        SV * svTreeViewObjectResults,
        SV * svDatastreamName,
        SV * svPropertyIndex);

    extern SV * 
    _TreeViewObjectResults_AddDynamicObjectResults(
        SV * svTreeViewObjectResults,
        SV * svDynamicObjectName,
        SV * svNewObjectResults);

    extern SV * 
    _TreeViewObjectResults_GetDynamicObjectResults(
        SV * svTreeViewObjectResults,
        SV * svIndex);

    extern SV * 
    _TreeViewObjectResults_GetNumberOfDynamicObjectResults(
        SV * svTreeViewObjectResults);

#ifdef __cplusplus
}
#endif

