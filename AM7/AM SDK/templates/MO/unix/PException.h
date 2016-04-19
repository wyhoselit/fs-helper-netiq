//------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//------------------------------------------------------------------------------

#ifdef __cplusplus
extern "C" {
#endif

    void 
    _Exception_Throw(
        SV * svException);

    SV * 
    _Exception_new(
        void * exception,
        char * exceptionType);

#ifdef __cplusplus
}
#endif

