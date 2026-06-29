package com.xiaomi.push;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.os.Bundle;
import android.text.TextUtils;
import android.widget.RemoteViews;
import androidx.core.view.ViewCompat;
import com.huawei.hms.push.constant.RemoteMessageConst;

/* JADX INFO: loaded from: classes2.dex */
public class ep extends es {
    private int a;
    private Bitmap b;
    private Bitmap c;

    public ep(Context context, String str) {
        super(context, str);
        this.a = 16777216;
    }

    @Override // com.xiaomi.push.es
    /* JADX INFO: renamed from: a */
    public ep setLargeIcon(Bitmap bitmap) {
        if (b() && bitmap != null) {
            if (bitmap.getWidth() != 984 || 184 > bitmap.getHeight() || bitmap.getHeight() > 1678) {
                com.xiaomi.channel.commonutils.logger.b.m235a("colorful notification banner image resolution error, must belong to [984*184, 984*1678]");
            } else {
                this.b = bitmap;
            }
        }
        return this;
    }

    @Override // com.xiaomi.push.eq
    /* JADX INFO: renamed from: a */
    public ep mo512a(String str) {
        if (b() && !TextUtils.isEmpty(str)) {
            try {
                this.a = Color.parseColor(str);
            } catch (Exception unused) {
                com.xiaomi.channel.commonutils.logger.b.m235a("parse banner notification image text color error");
            }
        }
        return this;
    }

    @Override // com.xiaomi.push.es, android.app.Notification.Builder
    /* JADX INFO: renamed from: a */
    public es setLargeIcon(Bitmap bitmap) {
        return this;
    }

    @Override // com.xiaomi.push.es
    /* JADX INFO: renamed from: a */
    protected String mo517a() {
        return "notification_banner";
    }

    @Override // com.xiaomi.push.es, com.xiaomi.push.eq
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void mo510a() {
        RemoteViews remoteViewsA;
        Bitmap bitmapA;
        if (!b() || this.b == null) {
            b();
            return;
        }
        super.mo510a();
        Resources resources = mo517a().getResources();
        String packageName = mo517a().getPackageName();
        int iA = a(resources, "bg", "id", packageName);
        if (m.a(mo517a()) >= 10) {
            remoteViewsA = mo517a();
            bitmapA = a(this.b, 30.0f);
        } else {
            remoteViewsA = mo517a();
            bitmapA = this.b;
        }
        remoteViewsA.setImageViewBitmap(iA, bitmapA);
        int iA2 = a(resources, RemoteMessageConst.Notification.ICON, "id", packageName);
        if (this.c != null) {
            mo517a().setImageViewBitmap(iA2, this.c);
        } else {
            a(iA2);
        }
        int iA3 = a(resources, "title", "id", packageName);
        mo517a().setTextViewText(iA3, this.f779a);
        if (this.f782a != null && this.a == 16777216) {
            mo512a(this.f782a.get("notification_image_text_color"));
        }
        RemoteViews remoteViewsA2 = mo517a();
        int i = this.a;
        remoteViewsA2.setTextColor(iA3, (i == 16777216 || !a(i)) ? -1 : ViewCompat.MEASURED_STATE_MASK);
        setCustomContentView(mo517a());
        Bundle bundle = new Bundle();
        bundle.putBoolean("miui.customHeight", true);
        addExtras(bundle);
    }

    @Override // com.xiaomi.push.es
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    protected boolean mo511a() {
        if (!m.m767a()) {
            return false;
        }
        Resources resources = mo517a().getResources();
        String packageName = mo517a().getPackageName();
        return (a(mo517a().getResources(), "bg", "id", mo517a().getPackageName()) == 0 || a(resources, RemoteMessageConst.Notification.ICON, "id", packageName) == 0 || a(resources, "title", "id", packageName) == 0 || m.a(mo517a()) < 9) ? false : true;
    }

    public ep b(Bitmap bitmap) {
        if (b() && bitmap != null) {
            this.c = bitmap;
        }
        return this;
    }

    @Override // com.xiaomi.push.es
    protected String b() {
        return null;
    }
}
