package com.g.gysdk.cta;

import android.app.Activity;
import android.text.TextUtils;
import com.cmic.sso.sdk.AuthRegisterViewConfig;
import com.g.gysdk.GyCode;
import com.g.gysdk.GyErrorCode;
import com.g.gysdk.a.au;
import com.g.gysdk.a.c;
import com.g.gysdk.a.t;
import com.g.gysdk.view.ELoginActivity;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class b implements AuthPageListener {
    private ELoginThemeConfig a;
    private com.g.gysdk.a b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f462c;
    private final HashMap<String, AuthRegisterViewConfig> d;
    private a e;
    private AuthPageListener f;

    public interface a {
        void a();

        void b();

        boolean c();
    }

    /* JADX INFO: renamed from: com.g.gysdk.cta.b$b, reason: collision with other inner class name */
    private static class C0056b {
        private static final b a = new b();
    }

    private b() {
        this.d = new HashMap<>();
    }

    public static b a() {
        return C0056b.a;
    }

    public void a(int i, ELoginThemeConfig eLoginThemeConfig, com.g.gysdk.a aVar) {
        if (eLoginThemeConfig == null) {
            c.a(false, null, i, aVar);
            return;
        }
        this.a = eLoginThemeConfig;
        this.b = aVar;
        this.f462c = i;
        if (t.a().e()) {
            ELoginActivity.start();
        } else {
            com.g.gysdk.a.a(aVar, new com.g.gysdk.b(GyCode.LOGIN_ERROR, GyErrorCode.INVALID_PRELOGIN, "预登录无效").a("eLogin", ""));
        }
    }

    public void a(AuthPageListener authPageListener) {
        this.f = authPageListener;
    }

    public void a(ELoginThemeConfig eLoginThemeConfig, com.g.gysdk.a aVar) {
        this.a = eLoginThemeConfig;
        this.b = aVar;
        this.f462c = 5000;
        if (t.a().e()) {
            ELoginActivity.start();
        } else {
            com.g.gysdk.a.a(aVar, new com.g.gysdk.b(GyCode.LOGIN_ERROR, GyErrorCode.INVALID_PRELOGIN, "预登录无效").a("eLogin", ""));
        }
    }

    public void a(a aVar) {
        this.e = aVar;
    }

    public void a(String str, AuthRegisterViewConfig authRegisterViewConfig) {
        try {
            if (!TextUtils.isEmpty(str) && authRegisterViewConfig != null) {
                this.d.put(str, authRegisterViewConfig);
                return;
            }
            au.b("id或viewConfig为空");
        } catch (Throwable th) {
            au.a(th);
        }
    }

    public void b() {
        try {
            a aVar = this.e;
            if (aVar != null) {
                aVar.a();
            }
        } catch (Throwable th) {
            au.a(th);
        }
    }

    public void c() {
        b();
        try {
            this.a = null;
            this.d.clear();
            this.e = null;
            this.f = null;
            au.a("GyELoginHelper", "cancelELogin");
        } catch (Throwable th) {
            au.a(th);
        }
    }

    public void d() {
        this.d.clear();
    }

    public HashMap<String, AuthRegisterViewConfig> e() {
        return this.d;
    }

    public void f() {
        this.e = null;
    }

    public ELoginThemeConfig g() {
        return this.a;
    }

    public com.g.gysdk.a h() {
        return this.b;
    }

    public int i() {
        return this.f462c;
    }

    public boolean j() {
        try {
            a aVar = this.e;
            if (aVar != null) {
                return aVar.c();
            }
            return false;
        } catch (Throwable th) {
            au.a(th);
            return false;
        }
    }

    public void k() {
        try {
            a aVar = this.e;
            if (aVar != null) {
                aVar.b();
            }
        } catch (Throwable th) {
            au.a(th);
        }
    }

    @Override // com.g.gysdk.cta.AuthPageListener
    public void onAuthActivityCreate(Activity activity) {
        try {
            au.a("GyELoginHelper", "onAuthActivityCreate");
            AuthPageListener authPageListener = this.f;
            if (authPageListener != null) {
                authPageListener.onAuthActivityCreate(activity);
            }
        } catch (Throwable th) {
            au.a(th);
            au.a((Object) ("onAuthActivityCreate:" + th));
        }
    }

    @Override // com.g.gysdk.cta.AuthPageListener
    public void onAuthWebActivityCreate(Activity activity) {
        try {
            au.a("GyELoginHelper", "onAuthWebActivityCreate");
            AuthPageListener authPageListener = this.f;
            if (authPageListener != null) {
                authPageListener.onAuthWebActivityCreate(activity);
            }
        } catch (Throwable th) {
            au.a(th);
            au.a((Object) ("onAuthWebActivityCreate:" + th));
        }
    }

    @Override // com.g.gysdk.cta.AuthPageListener
    public void onLoginButtonClick() {
        try {
            au.a("GyELoginHelper", "onLoginButtonClick");
            AuthPageListener authPageListener = this.f;
            if (authPageListener != null) {
                authPageListener.onLoginButtonClick();
            }
        } catch (Throwable th) {
            au.a(th);
            au.a((Object) ("onLoginButtonClick:" + th));
        }
    }

    @Override // com.g.gysdk.cta.AuthPageListener
    public void onPrivacyCheckBoxClick(boolean z) {
        try {
            au.a("GyELoginHelper", "onPrivacyCheckBoxClick:" + z);
            AuthPageListener authPageListener = this.f;
            if (authPageListener != null) {
                authPageListener.onPrivacyCheckBoxClick(z);
            }
        } catch (Throwable th) {
            au.a(th);
            au.a((Object) ("onPrivacyCheckBoxClick:" + th));
        }
    }

    @Override // com.g.gysdk.cta.AuthPageListener
    public void onPrivacyClick(String str, String str2) {
        try {
            au.a("GyELoginHelper", "onPrivacyClick:" + str + str2);
            AuthPageListener authPageListener = this.f;
            if (authPageListener != null) {
                authPageListener.onPrivacyClick(str, str2);
            }
        } catch (Throwable th) {
            au.a(th);
            au.a((Object) ("onPrivacyClick:" + th));
        }
    }
}
