package io.dcloud.feature.p054ui.nativeui;

import android.app.Activity;
import android.os.Build;
import android.view.View;
import android.view.WindowManager;
import android.widget.TextView;
import android.widget.Toast;
import com.amap.api.services.core.AMapException;
import io.dcloud.common.DHInterface.ICallBack;
import java.util.ArrayList;

/* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.b */
/* JADX INFO: loaded from: classes.dex */
public class C2285b extends Toast implements ICallBack {

    /* JADX INFO: renamed from: a */
    private static ArrayList<C2285b> f6179a = new ArrayList<>();

    /* JADX INFO: renamed from: b */
    View f6180b;

    /* JADX INFO: renamed from: c */
    TextView f6181c;

    /* JADX INFO: renamed from: d */
    WindowManager.LayoutParams f6182d;

    /* JADX INFO: renamed from: e */
    WindowManager f6183e;

    /* JADX INFO: renamed from: f */
    String f6184f;

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.b$a */
    /* JADX INFO: loaded from: classes2.dex */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            C2285b.this.m6352a();
        }
    }

    public C2285b(Activity activity, String str) {
        super(activity);
        this.f6180b = null;
        this.f6181c = null;
        this.f6182d = null;
        this.f6183e = null;
        this.f6184f = str;
        this.f6183e = activity.getWindowManager();
        TextView textView = new TextView(activity);
        this.f6181c = textView;
        this.f6180b = textView;
        textView.setPadding(20, 20, 20, 20);
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, 2, 8, -2);
        this.f6182d = layoutParams;
        layoutParams.gravity = 17;
    }

    /* JADX INFO: renamed from: a */
    public void m6355a(View view, TextView textView) {
        this.f6180b = view;
        this.f6181c = textView;
    }

    @Override // android.widget.Toast
    public void setDuration(int i) {
        if (i == 1) {
            i = 3500;
        } else if (i == 0) {
            i = AMapException.CODE_AMAP_SERVICE_TABLEID_NOT_EXIST;
        }
        super.setDuration(i);
    }

    @Override // android.widget.Toast
    public void setGravity(int i, int i2, int i3) {
        WindowManager.LayoutParams layoutParams = this.f6182d;
        layoutParams.gravity = i;
        layoutParams.x = i2;
        layoutParams.y = i3;
        super.setGravity(i, i2, i3);
    }

    @Override // android.widget.Toast
    public void setText(CharSequence charSequence) {
        this.f6181c.setText(charSequence);
        super.setText(charSequence);
    }

    @Override // android.widget.Toast
    public synchronized void show() {
        f6179a.add(this);
        this.f6183e.addView(this.f6180b, this.f6182d);
        this.f6180b.postDelayed(new a(), getDuration());
    }

    @Override // io.dcloud.common.DHInterface.ICallBack
    public Object onCallBack(int i, Object obj) {
        if (Build.VERSION.SDK_INT > 19) {
            return null;
        }
        m6352a();
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public synchronized void m6352a() {
        View view = this.f6180b;
        if (view != null) {
            try {
                this.f6183e.removeViewImmediate(view);
            } catch (Exception unused) {
            }
            f6179a.remove(this);
            this.f6180b = null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m6354a(String str) {
        if (!f6179a.isEmpty()) {
            for (int size = f6179a.size() - 1; size >= 0; size--) {
                f6179a.get(size).m6352a();
            }
            f6179a.clear();
        }
    }
}
