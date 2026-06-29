package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.res.Resources;
import android.util.AttributeSet;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewStub;
import com.taobao.weex.p023el.parse.Operators;
import java.lang.reflect.Constructor;
import java.util.HashMap;
import java.util.HashSet;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fb */
/* JADX INFO: compiled from: PluginContext.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0629fb extends ContextThemeWrapper {

    /* JADX INFO: renamed from: d */
    private static final String[] f995d = {"android.widget", "android.webkit", "android.app"};

    /* JADX INFO: renamed from: a */
    private Resources f996a;

    /* JADX INFO: renamed from: b */
    private LayoutInflater f997b;

    /* JADX INFO: renamed from: c */
    private ClassLoader f998c;

    /* JADX INFO: renamed from: e */
    private a f999e;

    /* JADX INFO: renamed from: f */
    private LayoutInflater.Factory f1000f;

    public C0629fb(Context context, int i, ClassLoader classLoader) {
        super(context, i);
        this.f999e = new a();
        this.f1000f = new LayoutInflater.Factory() { // from class: com.amap.api.col.3sl.fb.1
            @Override // android.view.LayoutInflater.Factory
            public final View onCreateView(String str, Context context2, AttributeSet attributeSet) {
                return C0629fb.this.m1806a(str, context2, attributeSet);
            }
        };
        this.f996a = C0630fc.m1808a();
        this.f998c = classLoader;
    }

    @Override // android.view.ContextThemeWrapper, android.content.ContextWrapper, android.content.Context
    public final Resources getResources() {
        Resources resources = this.f996a;
        return resources != null ? resources : super.getResources();
    }

    @Override // android.view.ContextThemeWrapper, android.content.ContextWrapper, android.content.Context
    public final Object getSystemService(String str) {
        if (!"layout_inflater".equals(str)) {
            return super.getSystemService(str);
        }
        if (this.f997b == null) {
            LayoutInflater layoutInflater = (LayoutInflater) super.getSystemService(str);
            if (layoutInflater != null) {
                this.f997b = layoutInflater.cloneInContext(this);
            }
            this.f997b.setFactory(this.f1000f);
            this.f997b = this.f997b.cloneInContext(this);
        }
        return this.f997b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.fb$a */
    /* JADX INFO: compiled from: PluginContext.java */
    public class a {

        /* JADX INFO: renamed from: a */
        public HashSet<String> f1002a = new HashSet<>();

        /* JADX INFO: renamed from: b */
        public HashMap<String, Constructor<?>> f1003b = new HashMap<>();

        public a() {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0067 A[PHI: r5
      0x0067: PHI (r5v1 java.lang.Class<?>) = 
      (r5v0 java.lang.Class<?>)
      (r5v12 java.lang.Class<?>)
      (r5v12 java.lang.Class<?>)
      (r5v12 java.lang.Class<?>)
      (r5v12 java.lang.Class<?>)
     binds: [B:26:0x0065, B:17:0x0051, B:20:0x0056, B:25:0x0063, B:22:0x005e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final View m1806a(String str, Context context, AttributeSet attributeSet) {
        Class<?> clsLoadClass;
        if (this.f999e.f1002a.contains(str)) {
            return null;
        }
        Constructor<?> constructor = this.f999e.f1003b.get(str);
        if (constructor == null) {
            try {
                if (str.contains("api.navi")) {
                    clsLoadClass = this.f998c.loadClass(str);
                } else {
                    String[] strArr = f995d;
                    int length = strArr.length;
                    int i = 0;
                    while (true) {
                        if (i >= length) {
                            clsLoadClass = null;
                            break;
                        }
                        String str2 = strArr[i];
                        try {
                            clsLoadClass = this.f998c.loadClass(str2 + Operators.DOT_STR + str);
                            break;
                        } catch (Throwable unused) {
                            i++;
                        }
                    }
                }
            } catch (Throwable unused2) {
                clsLoadClass = null;
            }
            if (clsLoadClass != null && clsLoadClass != ViewStub.class) {
                boolean z = clsLoadClass.getClassLoader() == this.f998c;
                if (!z) {
                    this.f999e.f1002a.add(str);
                    return null;
                }
                try {
                    constructor = clsLoadClass.getConstructor(Context.class, AttributeSet.class);
                    this.f999e.f1003b.put(str, constructor);
                } catch (Throwable unused3) {
                }
            }
        }
        if (constructor == null) {
            return null;
        }
        try {
            return (View) constructor.newInstance(context, attributeSet);
        } catch (Throwable unused4) {
            return null;
        }
    }
}
