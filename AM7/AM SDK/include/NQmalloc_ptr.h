//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQmalloc_ptr_H_INCLUDED
#define NQmalloc_ptr_H_INCLUDED

//-------------------------------------------------------------------------------
//
// An equivalent macro to std::auto_ptr for memory that is allocated with
// malloc rather than new (which must be freed rather than deleted).
//
//-------------------------------------------------------------------------------

template<class T>
class NQmalloc_ptr
{
public:
    NQmalloc_ptr(T * ptr) :
        m_ptr(ptr)
    {
    };

    ~NQmalloc_ptr()
    {
        if (NULL != m_ptr) {
            free((void *) m_ptr);
        }
    };

    T * get() const
    {
        return m_ptr;
    };

    void release()
    {
        m_ptr = NULL;
    };

private:
    T * m_ptr;
};

#endif /* NQmalloc_ptr_H_INCLUDED */
