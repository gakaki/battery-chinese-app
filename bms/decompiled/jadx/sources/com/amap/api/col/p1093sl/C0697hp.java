package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.Parcelable;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.help.Inputtips;
import com.amap.api.services.help.InputtipsQuery;
import com.amap.api.services.help.Tip;
import com.amap.api.services.interfaces.IInputtipsSearch;
import java.util.ArrayList;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hp */
/* JADX INFO: compiled from: InputtipsSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0697hp implements IInputtipsSearch {

    /* JADX INFO: renamed from: a */
    private Context f1277a;

    /* JADX INFO: renamed from: b */
    private Inputtips.InputtipsListener f1278b;

    /* JADX INFO: renamed from: c */
    private Handler f1279c;

    /* JADX INFO: renamed from: d */
    private InputtipsQuery f1280d;

    @Override // com.amap.api.services.interfaces.IInputtipsSearch
    public final InputtipsQuery getQuery() {
        return this.f1280d;
    }

    @Override // com.amap.api.services.interfaces.IInputtipsSearch
    public final void setInputtipsListener(Inputtips.InputtipsListener inputtipsListener) {
        this.f1278b = inputtipsListener;
    }

    @Override // com.amap.api.services.interfaces.IInputtipsSearch
    public final void setQuery(InputtipsQuery inputtipsQuery) {
        this.f1280d = inputtipsQuery;
    }

    public C0697hp(Context context, Inputtips.InputtipsListener inputtipsListener) throws AMapException {
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1277a = context.getApplicationContext();
        this.f1278b = inputtipsListener;
        this.f1279c = HandlerC0656gb.m2070a();
    }

    public C0697hp(Context context, InputtipsQuery inputtipsQuery) {
        this.f1277a = context.getApplicationContext();
        this.f1280d = inputtipsQuery;
        this.f1279c = HandlerC0656gb.m2070a();
    }

    @Override // com.amap.api.services.interfaces.IInputtipsSearch
    public final void requestInputtipsAsyn() {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hp.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    messageObtainMessage.obj = C0697hp.this.f1278b;
                    messageObtainMessage.arg1 = 5;
                    try {
                        try {
                            C0697hp c0697hp = C0697hp.this;
                            ArrayList<? extends Parcelable> arrayListM2284a = c0697hp.m2284a(c0697hp.f1280d);
                            Bundle bundle = new Bundle();
                            bundle.putParcelableArrayList("result", arrayListM2284a);
                            messageObtainMessage.setData(bundle);
                            messageObtainMessage.what = 1000;
                        } catch (AMapException e) {
                            messageObtainMessage.what = e.getErrorCode();
                        }
                    } finally {
                        C0697hp.this.f1279c.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            C0644fq.m1911a(th, "Inputtips", "requestInputtipsAsynThrowable");
        }
    }

    @Override // com.amap.api.services.interfaces.IInputtipsSearch
    public final ArrayList<Tip> requestInputtips() throws AMapException {
        return m2284a(this.f1280d);
    }

    @Override // com.amap.api.services.interfaces.IInputtipsSearch
    public final void requestInputtips(String str, String str2) throws AMapException {
        requestInputtips(str, str2, null);
    }

    @Override // com.amap.api.services.interfaces.IInputtipsSearch
    public final void requestInputtips(String str, String str2, String str3) throws AMapException {
        if (str == null || str.equals("")) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        InputtipsQuery inputtipsQuery = new InputtipsQuery(str, str2);
        this.f1280d = inputtipsQuery;
        inputtipsQuery.setType(str3);
        requestInputtipsAsyn();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public ArrayList<Tip> m2284a(InputtipsQuery inputtipsQuery) throws AMapException {
        try {
            C0653fz.m2029a(this.f1277a);
            if (inputtipsQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (inputtipsQuery.getKeyword() == null || inputtipsQuery.getKeyword().equals("")) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            return new C0651fx(this.f1277a, inputtipsQuery).m1872d();
        } catch (Throwable th) {
            C0644fq.m1911a(th, "Inputtips", "requestInputtips");
            if (th instanceof AMapException) {
                throw th;
            }
            return null;
        }
    }
}
