package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Message;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.HandlerC0656gb;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.interfaces.INearbySearch;
import com.amap.api.services.nearby.NearbySearch;
import com.amap.api.services.nearby.NearbySearchResult;
import com.amap.api.services.nearby.UploadInfo;
import com.amap.api.services.nearby.UploadInfoCallback;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.regex.Pattern;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hq */
/* JADX INFO: compiled from: NearbySearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0698hq implements INearbySearch {

    /* JADX INFO: renamed from: e */
    private static long f1282e;

    /* JADX INFO: renamed from: b */
    private String f1284b;

    /* JADX INFO: renamed from: c */
    private Context f1285c;

    /* JADX INFO: renamed from: d */
    private HandlerC0656gb f1286d;

    /* JADX INFO: renamed from: f */
    private ExecutorService f1287f;

    /* JADX INFO: renamed from: k */
    private UploadInfoCallback f1292k;

    /* JADX INFO: renamed from: l */
    private TimerTask f1293l;

    /* JADX INFO: renamed from: a */
    private List<NearbySearch.NearbyListener> f1283a = new ArrayList();

    /* JADX INFO: renamed from: g */
    private LatLonPoint f1288g = null;

    /* JADX INFO: renamed from: h */
    private String f1289h = null;

    /* JADX INFO: renamed from: i */
    private boolean f1290i = false;

    /* JADX INFO: renamed from: j */
    private Timer f1291j = new Timer();

    @Override // com.amap.api.services.interfaces.INearbySearch
    public final void setUserID(String str) {
        this.f1284b = str;
    }

    public C0698hq(Context context) throws AMapException {
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1285c = context.getApplicationContext();
        this.f1286d = HandlerC0656gb.m2070a();
    }

    @Override // com.amap.api.services.interfaces.INearbySearch
    public final synchronized void addNearbyListener(NearbySearch.NearbyListener nearbyListener) {
        try {
            this.f1283a.add(nearbyListener);
        } catch (Throwable th) {
            C0644fq.m1911a(th, "NearbySearch", "addNearbyListener");
        }
    }

    @Override // com.amap.api.services.interfaces.INearbySearch
    public final synchronized void removeNearbyListener(NearbySearch.NearbyListener nearbyListener) {
        if (nearbyListener == null) {
            return;
        }
        try {
            this.f1283a.remove(nearbyListener);
        } catch (Throwable th) {
            C0644fq.m1911a(th, "NearbySearch", "removeNearbyListener");
        }
    }

    @Override // com.amap.api.services.interfaces.INearbySearch
    public final void clearUserInfoAsyn() {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hq.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = C0698hq.this.f1286d.obtainMessage();
                    messageObtainMessage.arg1 = 8;
                    messageObtainMessage.obj = C0698hq.this.f1283a;
                    try {
                        try {
                            C0698hq.this.m2287a();
                            messageObtainMessage.what = 1000;
                            if (C0698hq.this.f1286d == null) {
                                return;
                            }
                        } catch (AMapException e) {
                            messageObtainMessage.what = e.getErrorCode();
                            C0644fq.m1911a(e, "NearbySearch", "clearUserInfoAsyn");
                            if (C0698hq.this.f1286d == null) {
                                return;
                            }
                        }
                        C0698hq.this.f1286d.sendMessage(messageObtainMessage);
                    } catch (Throwable th) {
                        if (C0698hq.this.f1286d != null) {
                            C0698hq.this.f1286d.sendMessage(messageObtainMessage);
                        }
                        throw th;
                    }
                }
            });
        } catch (Throwable th) {
            C0644fq.m1911a(th, "NearbySearch", "clearUserInfoAsynThrowable");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public int m2287a() throws AMapException {
        try {
            if (this.f1290i) {
                throw new AMapException(AMapException.AMAP_CLIENT_UPLOADAUTO_STARTED_ERROR);
            }
            if (!m2292a(this.f1284b)) {
                throw new AMapException(AMapException.AMAP_CLIENT_USERID_ILLEGAL);
            }
            C0653fz.m2029a(this.f1285c);
            return new C0657gc(this.f1285c, this.f1284b).m1872d().intValue();
        } catch (AMapException e) {
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.INearbySearch
    public final synchronized void startUploadNearbyInfoAuto(UploadInfoCallback uploadInfoCallback, int i) {
        TimerTask timerTask;
        if (i < 7000) {
            i = 7000;
        }
        try {
            this.f1292k = uploadInfoCallback;
            if (this.f1290i && (timerTask = this.f1293l) != null) {
                timerTask.cancel();
            }
            this.f1290i = true;
            a aVar = new a(this, (byte) 0);
            this.f1293l = aVar;
            this.f1291j.schedule(aVar, 0L, i);
        } catch (Throwable th) {
            C0644fq.m1911a(th, "NearbySearch", "startUploadNearbyInfoAuto");
        }
    }

    @Override // com.amap.api.services.interfaces.INearbySearch
    public final synchronized void stopUploadNearbyInfoAuto() {
        TimerTask timerTask;
        try {
            timerTask = this.f1293l;
        } finally {
        }
        if (timerTask != null) {
            timerTask.cancel();
            this.f1290i = false;
            this.f1293l = null;
        } else {
            this.f1290i = false;
            this.f1293l = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public int m2289a(UploadInfo uploadInfo) {
        return this.f1290i ? AMapException.CODE_AMAP_CLIENT_UPLOADAUTO_STARTED_ERROR : m2294b(uploadInfo);
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2292a(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        return Pattern.compile("^[a-z0-9A-Z_-]{1,32}$").matcher(str).find();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public int m2294b(UploadInfo uploadInfo) {
        try {
            C0653fz.m2029a(this.f1285c);
            if (uploadInfo == null) {
                return AMapException.CODE_AMAP_CLIENT_NEARBY_NULL_RESULT;
            }
            long time = new Date().getTime();
            if (time - f1282e < 6500) {
                return AMapException.CODE_AMAP_CLIENT_UPLOAD_TOO_FREQUENT;
            }
            f1282e = time;
            String userID = uploadInfo.getUserID();
            if (!m2292a(userID)) {
                return AMapException.CODE_AMAP_CLIENT_USERID_ILLEGAL;
            }
            if (TextUtils.isEmpty(this.f1289h)) {
                this.f1289h = userID;
            }
            if (!userID.equals(this.f1289h)) {
                return AMapException.CODE_AMAP_CLIENT_USERID_ILLEGAL;
            }
            LatLonPoint point = uploadInfo.getPoint();
            if (point != null && !point.equals(this.f1288g)) {
                new C0659ge(this.f1285c, uploadInfo).m1872d();
                this.f1288g = point.copy();
                return 1000;
            }
            return AMapException.CODE_AMAP_CLIENT_UPLOAD_LOCATION_ERROR;
        } catch (AMapException e) {
            return e.getErrorCode();
        } catch (Throwable unused) {
            return 1900;
        }
    }

    @Override // com.amap.api.services.interfaces.INearbySearch
    public final void uploadNearbyInfoAsyn(final UploadInfo uploadInfo) {
        if (this.f1287f == null) {
            this.f1287f = Executors.newSingleThreadExecutor();
        }
        this.f1287f.submit(new Runnable() { // from class: com.amap.api.col.3sl.hq.2
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    Message messageObtainMessage = C0698hq.this.f1286d.obtainMessage();
                    messageObtainMessage.arg1 = 10;
                    messageObtainMessage.obj = C0698hq.this.f1283a;
                    messageObtainMessage.what = C0698hq.this.m2289a(uploadInfo);
                    C0698hq.this.f1286d.sendMessage(messageObtainMessage);
                } catch (Throwable th) {
                    C0644fq.m1911a(th, "NearbySearch", "uploadNearbyInfoAsyn");
                }
            }
        });
    }

    @Override // com.amap.api.services.interfaces.INearbySearch
    public final void searchNearbyInfoAsyn(final NearbySearch.NearbyQuery nearbyQuery) {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hq.3
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = C0698hq.this.f1286d.obtainMessage();
                    messageObtainMessage.arg1 = 9;
                    HandlerC0656gb.g gVar = new HandlerC0656gb.g();
                    gVar.f1091a = C0698hq.this.f1283a;
                    messageObtainMessage.obj = gVar;
                    try {
                        try {
                            gVar.f1092b = C0698hq.this.searchNearbyInfo(nearbyQuery);
                            messageObtainMessage.what = 1000;
                            if (C0698hq.this.f1286d == null) {
                                return;
                            }
                        } catch (AMapException e) {
                            messageObtainMessage.what = e.getErrorCode();
                            C0644fq.m1911a(e, "NearbySearch", "searchNearbyInfoAsyn");
                            if (C0698hq.this.f1286d == null) {
                                return;
                            }
                        }
                        C0698hq.this.f1286d.sendMessage(messageObtainMessage);
                    } catch (Throwable th) {
                        if (C0698hq.this.f1286d != null) {
                            C0698hq.this.f1286d.sendMessage(messageObtainMessage);
                        }
                        throw th;
                    }
                }
            });
        } catch (Throwable th) {
            C0644fq.m1911a(th, "NearbySearch", "searchNearbyInfoAsynThrowable");
        }
    }

    @Override // com.amap.api.services.interfaces.INearbySearch
    public final NearbySearchResult searchNearbyInfo(NearbySearch.NearbyQuery nearbyQuery) throws AMapException {
        try {
            C0653fz.m2029a(this.f1285c);
            if (!m2291a(nearbyQuery)) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            return new C0658gd(this.f1285c, nearbyQuery).m1872d();
        } catch (AMapException e) {
            throw e;
        } catch (Throwable th) {
            C0644fq.m1911a(th, "NearbySearch", "searchNearbyInfo");
            throw new AMapException(AMapException.AMAP_CLIENT_UNKNOWN_ERROR);
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2291a(NearbySearch.NearbyQuery nearbyQuery) {
        return (nearbyQuery == null || nearbyQuery.getCenterPoint() == null) ? false : true;
    }

    @Override // com.amap.api.services.interfaces.INearbySearch
    public final synchronized void destroy() {
        try {
            this.f1291j.cancel();
        } catch (Throwable th) {
            C0644fq.m1911a(th, "NearbySearch", "destryoy");
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.hq$a */
    /* JADX INFO: compiled from: NearbySearchCore.java */
    private class a extends TimerTask {
        private a() {
        }

        /* synthetic */ a(C0698hq c0698hq, byte b) {
            this();
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public final void run() {
            try {
                if (C0698hq.this.f1292k != null) {
                    int iM2294b = C0698hq.this.m2294b(C0698hq.this.f1292k.OnUploadInfoCallback());
                    Message messageObtainMessage = C0698hq.this.f1286d.obtainMessage();
                    messageObtainMessage.arg1 = 10;
                    messageObtainMessage.obj = C0698hq.this.f1283a;
                    messageObtainMessage.what = iM2294b;
                    C0698hq.this.f1286d.sendMessage(messageObtainMessage);
                }
            } catch (Throwable th) {
                C0644fq.m1911a(th, "NearbySearch", "UpdateDataTask");
            }
        }
    }
}
