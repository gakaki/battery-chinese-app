package com.facebook.imagepipeline.image;

/* JADX INFO: loaded from: classes2.dex */
public enum EncodedImageOrigin {
    NOT_SET("not_set"),
    NETWORK("network"),
    DISK("disk"),
    ENCODED_MEM_CACHE("encoded_mem_cache");

    private final String mOrigin;

    @Override // java.lang.Enum
    public String toString() {
        return this.mOrigin;
    }

    EncodedImageOrigin(String origin) {
        this.mOrigin = origin;
    }
}
