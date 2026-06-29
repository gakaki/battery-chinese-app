package c.t.m.g;

import android.content.ContentProviderClient;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import kotlin.UByte$$ExternalSyntheticBackport0;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class h1 {
    public Context a;

    public h1(Context context) {
        this.a = context;
    }

    public String a() {
        try {
            ContentProviderClient contentProviderClientAcquireContentProviderClient = this.a.getContentResolver().acquireContentProviderClient(Uri.parse("content://cn.nubia.identity/identity"));
            Bundle bundleCall = contentProviderClientAcquireContentProviderClient.call("getOAID", null, null);
            if (contentProviderClientAcquireContentProviderClient != null) {
                if (Build.VERSION.SDK_INT >= 24) {
                    UByte$$ExternalSyntheticBackport0.m((Object) contentProviderClientAcquireContentProviderClient);
                } else {
                    contentProviderClientAcquireContentProviderClient.release();
                }
            }
            if (bundleCall.getInt("code", -1) == 0) {
                return bundleCall.getString("id");
            }
            bundleCall.getString("message");
            return null;
        } catch (Exception e) {
            u4.a("NubiaDeviceIDHelper", "getID", e);
            return null;
        }
    }
}
