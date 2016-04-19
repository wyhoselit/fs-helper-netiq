/***********************************************************************
 *
 *  "$Id: //ral_depot/products/AM_SDK_2.0/common/code/NQMemoryCheckpoint.h#1 $"
 *
 *  DESCRIPTION: NQMemoryCheckpoint.h -- Help in the detection of memory
 *                  leaks.
 *
 *  AUTHORS:    Brad Grace (bmg)
 *
 *
 *  RELATED FILES:
 *
 *  CALL OVERVIEW:
 *
 **********************************************************************/
#pragma once

#if defined(DEBUG) || defined(_DEBUG)

/***********************************************************************
 * Constants
 **********************************************************************/
#define CRTDBG_MAP_ALLOC

/***********************************************************************
 * Headers
 **********************************************************************/
#include <stdlib.h>
#include <crtdbg.h>


/***********************************************************************
 * Name: NQMemoryCheckpoint
 *
 * Description: 
 *
 * The output will show up in the "Debug Output" window in the 
 * Visual studio debugger.  Here is some sample output:
 *
 *       ----------------------------------
 *       | Dumping Memory Stats:          |
 *       ----------------------------------
 *       0 bytes in 0 Free Blocks.
 *       500 bytes in 1 Normal Blocks.
 *       0 bytes in 0 CRT Blocks.
 *       0 bytes in 0 Ignore Blocks.
 *       0 bytes in 0 Client Blocks.
 *       Largest number used: 0 bytes.
 *       Total allocations: 500 bytes.
 *       ----------------------------------
 *       | Memory Dump Complete.          |
 *       ----------------------------------
 *
 * In this example, there was a 500 byte memory leak (from a single allocation) 
 * between where the MemoryCheckpoint object was instantiated and where it
 * was destructed.
 *
 **********************************************************************/
class NQMemoryCheckpoint
{
public:
    NQMemoryCheckpoint(void)
    {
        _CrtMemCheckpoint(&Start);
    }


    virtual ~NQMemoryCheckpoint(void)
    {
        _CrtMemCheckpoint(&End);
        
        if ( _CrtMemDifference( &Difference, &Start, &End) ) 
        {
            OutputDebugString("----------------------------------\n");
            OutputDebugString("| Dumping Memory Stats:          |\n");
            OutputDebugString("----------------------------------\n");
            _CrtMemDumpStatistics( &Difference );
            OutputDebugString("----------------------------------\n");
            OutputDebugString("| Memory Dump Complete.          |\n");
            OutputDebugString("----------------------------------\n");
        }
    }


private:
    _CrtMemState Start, End, Difference;

};

#define NQMEMORYCHECK()     NQMemoryCheckpoint __nqmemck__;

#else
#define NQMEMORYCHECK()     ((void)0)
#endif
