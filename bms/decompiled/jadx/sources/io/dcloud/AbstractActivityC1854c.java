package io.dcloud;

import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.os.Handler;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.common.DHInterface.IReflectAble;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.feature.internal.reflect.BroadcastReceiver;
import io.src.dcloud.adapter.DCloudBaseActivity;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: renamed from: io.dcloud.c */
/* JADX INFO: loaded from: classes.dex */
abstract class AbstractActivityC1854c extends DCloudBaseActivity implements IActivityHandler, IReflectAble {

    /* JADX INFO: renamed from: a */
    private int f4826a = 0;

    /* JADX INFO: renamed from: b */
    private HashMap<String, C2053d> f4827b = new HashMap<>();

    /* JADX INFO: renamed from: c */
    private HashMap<String, C2053d> f4828c = new HashMap<>();

    AbstractActivityC1854c() {
    }

    /* JADX INFO: renamed from: b */
    private void m5237b() {
        Iterator<C2053d> it = this.f4827b.values().iterator();
        while (it.hasNext()) {
            LocalBroadcastManager.getInstance(this).unregisterReceiver(it.next());
        }
        this.f4827b.clear();
        Iterator<C2053d> it2 = this.f4828c.values().iterator();
        while (it2.hasNext()) {
            unregisterReceiver(it2.next());
        }
        this.f4828c.clear();
    }

    public void callBack(String str, Bundle bundle) {
    }

    public int getActivityState() {
        return this.f4826a;
    }

    public Context getContext() {
        return this.that;
    }

    public String getUrlByFilePath(String str, String str2) {
        return "";
    }

    public boolean isMultiProcessMode() {
        return false;
    }

    public void onAsyncStartAppEnd(String str, Object obj) {
    }

    public Object onAsyncStartAppStart(String str) {
        return null;
    }

    public void registerLocalReceiver(BroadcastReceiver broadcastReceiver, IntentFilter intentFilter) {
        C2053d c2053d = new C2053d(broadcastReceiver, intentFilter);
        try {
            LocalBroadcastManager.getInstance(this).registerReceiver(c2053d, intentFilter);
            this.f4827b.put(broadcastReceiver.toString(), c2053d);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public Intent registerReceiver(BroadcastReceiver broadcastReceiver, IntentFilter intentFilter, String str, Handler handler) {
        Intent intentRegisterReceiver;
        C2053d c2053d = new C2053d(broadcastReceiver, intentFilter);
        try {
            intentRegisterReceiver = registerReceiver(c2053d, intentFilter, str, handler);
        } catch (Exception e) {
            e = e;
            intentRegisterReceiver = null;
        }
        try {
            this.f4828c.put(broadcastReceiver.toString(), c2053d);
        } catch (Exception e2) {
            e = e2;
            e.printStackTrace();
        }
        return intentRegisterReceiver;
    }

    public void sendLocalBroadcast(Intent intent) {
        LocalBroadcastManager.getInstance(this).sendBroadcast(intent);
    }

    public void unregisterReceiver(BroadcastReceiver broadcastReceiver) {
        C2053d c2053dRemove = this.f4827b.remove(broadcastReceiver.toString());
        if (c2053dRemove != null) {
            LocalBroadcastManager.getInstance(this).unregisterReceiver(c2053dRemove);
        }
        C2053d c2053dRemove2 = this.f4828c.remove(broadcastReceiver.toString());
        if (c2053dRemove2 != null) {
            unregisterReceiver(c2053dRemove2);
        }
    }

    @Override // io.src.dcloud.adapter.DCloudBaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        this.f4826a = 1;
        super.onCreate(bundle);
        AndroidResources.initAndroidResources(this.that);
    }

    @Override // io.src.dcloud.adapter.DCloudBaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onDestroy() {
        this.f4826a = 0;
        super.onDestroy();
        try {
            m5237b();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        this.f4826a = 2;
        super.onPause();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        this.f4826a = 1;
        super.onResume();
    }

    public void registerReceiver(BroadcastReceiver broadcastReceiver, IntentFilter intentFilter) {
        C2053d c2053d = new C2053d(broadcastReceiver, intentFilter);
        try {
            registerReceiver(c2053d, intentFilter);
            this.f4828c.put(broadcastReceiver.toString(), c2053d);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
