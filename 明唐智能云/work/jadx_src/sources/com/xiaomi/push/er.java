package com.xiaomi.push;

import android.app.PendingIntent;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.RoundRectShape;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.widget.RemoteViews;
import androidx.core.view.ViewCompat;
import com.huawei.hms.push.constant.RemoteMessageConst;

/* JADX INFO: loaded from: classes2.dex */
public class er extends es {
    private int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private PendingIntent f774a;
    private int b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private Bitmap f775b;
    private int c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private CharSequence f776c;

    public er(Context context, int i, String str) {
        super(context, i, str);
        this.a = 16777216;
        this.b = 16777216;
        this.c = 16777216;
    }

    private Drawable a(int i, int i2, int i3, float f) {
        ShapeDrawable shapeDrawable = new ShapeDrawable();
        shapeDrawable.setShape(new RoundRectShape(new float[]{f, f, f, f, f, f, f, f}, null, null));
        shapeDrawable.getPaint().setColor(i);
        shapeDrawable.getPaint().setStyle(Paint.Style.FILL);
        shapeDrawable.setIntrinsicWidth(i2);
        shapeDrawable.setIntrinsicHeight(i3);
        return shapeDrawable;
    }

    private void a(RemoteViews remoteViews, int i, int i2, int i3, boolean z) {
        int iA = a(6.0f);
        remoteViews.setViewPadding(i, iA, 0, iA, 0);
        int i4 = z ? -1 : ViewCompat.MEASURED_STATE_MASK;
        remoteViews.setTextColor(i2, i4);
        remoteViews.setTextColor(i3, i4);
    }

    @Override // com.xiaomi.push.es
    /* JADX INFO: renamed from: a */
    public er setLargeIcon(Bitmap bitmap) {
        if (b() && bitmap != null) {
            if (bitmap.getWidth() != 984 || bitmap.getHeight() < 177 || bitmap.getHeight() > 207) {
                com.xiaomi.channel.commonutils.logger.b.m235a("colorful notification bg image resolution error, must [984*177, 984*207]");
            } else {
                this.f775b = bitmap;
            }
        }
        return this;
    }

    public er a(CharSequence charSequence, PendingIntent pendingIntent) {
        if (b()) {
            super.addAction(0, charSequence, pendingIntent);
            this.f776c = charSequence;
            this.f774a = pendingIntent;
        }
        return this;
    }

    @Override // com.xiaomi.push.eq
    /* JADX INFO: renamed from: a */
    public er mo512a(String str) {
        if (b() && !TextUtils.isEmpty(str)) {
            try {
                this.b = Color.parseColor(str);
            } catch (Exception unused) {
                com.xiaomi.channel.commonutils.logger.b.m235a("parse colorful notification button bg color error");
            }
        }
        return this;
    }

    @Override // com.xiaomi.push.es
    /* JADX INFO: renamed from: a */
    protected String mo517a() {
        return "notification_colorful";
    }

    @Override // com.xiaomi.push.es, com.xiaomi.push.eq
    /* JADX INFO: renamed from: a */
    public void mo510a() {
        RemoteViews remoteViewsA;
        Bitmap bitmapA;
        boolean zA;
        RemoteViews remoteViewsA2;
        RemoteViews remoteViewsA3;
        Drawable drawableA;
        if (!b()) {
            b();
            return;
        }
        super.mo510a();
        Resources resources = mo517a().getResources();
        String packageName = mo517a().getPackageName();
        int iA = a(resources, RemoteMessageConst.Notification.ICON, "id", packageName);
        if (this.f777a == null) {
            a(iA);
        } else {
            mo517a().setImageViewBitmap(iA, this.f777a);
        }
        int iA2 = a(resources, "title", "id", packageName);
        int iA3 = a(resources, "content", "id", packageName);
        mo517a().setTextViewText(iA2, this.f779a);
        mo517a().setTextViewText(iA3, this.f784b);
        if (!TextUtils.isEmpty(this.f776c)) {
            int iA4 = a(resources, "buttonContainer", "id", packageName);
            int iA5 = a(resources, "button", "id", packageName);
            int iA6 = a(resources, "buttonBg", "id", packageName);
            mo517a().setViewVisibility(iA4, 0);
            mo517a().setTextViewText(iA5, this.f776c);
            mo517a().setOnClickPendingIntent(iA4, this.f774a);
            if (this.b != 16777216) {
                int iA7 = a(70.0f);
                int iA8 = a(29.0f);
                mo517a().setImageViewBitmap(iA6, com.xiaomi.push.service.al.a(a(this.b, iA7, iA8, iA8 / 2.0f)));
                mo517a().setTextColor(iA5, a(this.b) ? -1 : ViewCompat.MEASURED_STATE_MASK);
            }
        }
        int iA9 = a(resources, "bg", "id", packageName);
        int iA10 = a(resources, "container", "id", packageName);
        if (this.a != 16777216) {
            if (m.a(mo517a()) >= 10) {
                remoteViewsA3 = mo517a();
                drawableA = a(this.a, 984, 192, 30.0f);
            } else {
                remoteViewsA3 = mo517a();
                drawableA = a(this.a, 984, 192, 0.0f);
            }
            remoteViewsA3.setImageViewBitmap(iA9, com.xiaomi.push.service.al.a(drawableA));
            remoteViewsA2 = mo517a();
            zA = a(this.a);
        } else {
            if (this.f775b == null) {
                if (Build.VERSION.SDK_INT >= 24) {
                    mo517a().setViewVisibility(iA, 8);
                    mo517a().setViewVisibility(iA9, 8);
                    try {
                        bk.a((Object) this, "setStyle", v.a(mo517a(), "android.app.Notification$DecoratedCustomViewStyle").getConstructor(new Class[0]).newInstance(new Object[0]));
                    } catch (Exception unused) {
                        com.xiaomi.channel.commonutils.logger.b.m235a("load class DecoratedCustomViewStyle failed");
                    }
                }
                Bundle bundle = new Bundle();
                bundle.putBoolean("miui.customHeight", true);
                addExtras(bundle);
                setCustomContentView(mo517a());
            }
            if (m.a(mo517a()) >= 10) {
                remoteViewsA = mo517a();
                bitmapA = a(this.f775b, 30.0f);
            } else {
                remoteViewsA = mo517a();
                bitmapA = this.f775b;
            }
            remoteViewsA.setImageViewBitmap(iA9, bitmapA);
            if (this.f782a != null && this.c == 16777216) {
                c(this.f782a.get("notification_image_text_color"));
            }
            int i = this.c;
            zA = i == 16777216 || !a(i);
            remoteViewsA2 = mo517a();
        }
        a(remoteViewsA2, iA10, iA2, iA3, zA);
        Bundle bundle2 = new Bundle();
        bundle2.putBoolean("miui.customHeight", true);
        addExtras(bundle2);
        setCustomContentView(mo517a());
    }

    @Override // com.xiaomi.push.es
    /* JADX INFO: renamed from: a */
    protected boolean mo511a() {
        if (!m.m767a()) {
            return false;
        }
        Resources resources = mo517a().getResources();
        String packageName = mo517a().getPackageName();
        return (a(resources, RemoteMessageConst.Notification.ICON, "id", packageName) == 0 || a(resources, "title", "id", packageName) == 0 || a(resources, "content", "id", packageName) == 0) ? false : true;
    }

    public er b(String str) {
        if (b() && !TextUtils.isEmpty(str)) {
            try {
                this.a = Color.parseColor(str);
            } catch (Exception unused) {
                com.xiaomi.channel.commonutils.logger.b.m235a("parse colorful notification bg color error");
            }
        }
        return this;
    }

    @Override // com.xiaomi.push.es
    protected String b() {
        return "notification_colorful_copy";
    }

    public er c(String str) {
        if (b() && !TextUtils.isEmpty(str)) {
            try {
                this.c = Color.parseColor(str);
            } catch (Exception unused) {
                com.xiaomi.channel.commonutils.logger.b.m235a("parse colorful notification image text color error");
            }
        }
        return this;
    }
}
