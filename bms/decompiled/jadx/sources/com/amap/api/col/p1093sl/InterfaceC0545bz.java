package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bz */
/* JADX INFO: compiled from: IDownloadListener.java */
/* JADX INFO: loaded from: classes.dex */
public interface InterfaceC0545bz {
    /* JADX INFO: renamed from: a */
    void mo976a(long j, long j2);

    /* JADX INFO: renamed from: a */
    void mo977a(a aVar);

    /* JADX INFO: renamed from: m */
    void mo993m();

    /* JADX INFO: renamed from: n */
    void mo994n();

    /* JADX INFO: renamed from: o */
    void mo995o();

    /* JADX INFO: renamed from: com.amap.api.col.3sl.bz$a */
    /* JADX INFO: compiled from: IDownloadListener.java */
    public enum a {
        amap_exception(-1),
        network_exception(-1),
        file_io_exception(0),
        success_no_exception(1),
        cancel_no_exception(2);


        /* JADX INFO: renamed from: f */
        private int f489f;

        a(int i) {
            this.f489f = i;
        }
    }
}
