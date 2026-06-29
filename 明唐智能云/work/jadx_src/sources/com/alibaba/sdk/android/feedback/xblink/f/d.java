package com.alibaba.sdk.android.feedback.xblink.f;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import com.alibaba.sdk.android.feedback.xblink.webview.XBHybridWebView;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.locks.ReentrantReadWriteLock;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class d implements Handler.Callback {
    private static final Pattern a = Pattern.compile("hybrid://(.+?):(.+?)/(.+?)(\\?(.*?))?");
    private static d g;
    private boolean k;
    private final int b = 0;
    private final int c = 1;
    private final int d = 2;
    private final int e = 3;
    private final int f = 4;
    private boolean i = true;
    private final List j = new ArrayList();
    private ReentrantReadWriteLock l = new ReentrantReadWriteLock();
    private boolean m = false;
    private Handler h = new Handler(Looper.getMainLooper(), this);

    private d() {
    }

    public static synchronized d a() {
        if (g == null) {
            g = new d();
        }
        return g;
    }

    private f a(String str) {
        e eVar = null;
        if (str == null) {
            return null;
        }
        Matcher matcher = a.matcher(str);
        if (matcher.matches()) {
            f fVar = new f(this, eVar);
            int iGroupCount = matcher.groupCount();
            if (iGroupCount >= 5) {
                fVar.f = matcher.group(5);
            }
            if (iGroupCount >= 3) {
                fVar.d = matcher.group(1);
                fVar.g = matcher.group(2);
                fVar.e = matcher.group(3);
                return fVar;
            }
        }
        return null;
    }

    private void a(int i, f fVar) {
        Message messageObtain = Message.obtain();
        messageObtain.what = i;
        messageObtain.obj = fVar;
        this.h.sendMessage(messageObtain);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(f fVar, String str) {
        if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
            com.alibaba.sdk.android.feedback.xblink.i.g.a("WVJsBridge", String.format("callMethod-obj:%s method:%s param:%s sid:%s", fVar.d, fVar.e, fVar.f, fVar.g));
        }
        if (!this.i || fVar.a == null) {
            com.alibaba.sdk.android.feedback.xblink.i.g.e("WVJsBridge", "jsbridge is closed.");
            a(4, fVar);
            return;
        }
        if (!this.k) {
            try {
                this.l.readLock().lock();
                if (!this.j.isEmpty()) {
                    Iterator it = this.j.iterator();
                    while (it.hasNext()) {
                        if (!((g) it.next()).a(str, fVar.d, fVar.e, fVar.f)) {
                            com.alibaba.sdk.android.feedback.xblink.i.g.e("WVJsBridge", "preprocessor call fail, callMethod cancel.");
                            a(3, fVar);
                            return;
                        }
                    }
                }
            } finally {
                this.l.readLock().unlock();
            }
        }
        Map mapA = k.a(fVar.d, fVar.e);
        if (mapA != null) {
            if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
                com.alibaba.sdk.android.feedback.xblink.i.g.c("WVJsBridge", "call method through alias name. newObject: " + ((String) mapA.get("name")) + " newMethod: " + ((String) mapA.get("method")));
            }
            fVar.d = (String) mapA.get("name");
            fVar.e = (String) mapA.get("method");
        }
        Object jsObject = fVar.a.getJsObject(fVar.d);
        if (jsObject == null) {
            com.alibaba.sdk.android.feedback.xblink.i.g.e("WVJsBridge", "callMethod: Plugin " + fVar.d + " didn't found, you should call WVPluginManager.registerPlugin first.");
        } else {
            if (jsObject instanceof a) {
                com.alibaba.sdk.android.feedback.xblink.i.g.c("WVJsBridge", "call new method execute.");
                fVar.b = jsObject;
                a(0, fVar);
                return;
            }
            try {
                if (fVar.e != null) {
                    Method method = jsObject.getClass().getMethod(fVar.e, Object.class, String.class);
                    if (method.isAnnotationPresent(n.class)) {
                        fVar.b = jsObject;
                        fVar.c = method;
                        a(1, fVar);
                        return;
                    } else {
                        com.alibaba.sdk.android.feedback.xblink.i.g.e("WVJsBridge", "callMethod: Method " + fVar.e + " didn't has @WindVaneInterface annotation, obj=" + fVar.d);
                    }
                }
            } catch (NoSuchMethodException unused) {
                com.alibaba.sdk.android.feedback.xblink.i.g.b("WVJsBridge", "callMethod: Method " + fVar.e + " didn't found. It must has two parameter, Object.class and String.class, obj=" + fVar.d);
            }
        }
        a(2, fVar);
    }

    public void a(XBHybridWebView xBHybridWebView, String str) {
        if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
            com.alibaba.sdk.android.feedback.xblink.i.g.a("WVJsBridge", "callMethod: url=" + str);
        }
        if (!this.m) {
            com.alibaba.sdk.android.feedback.xblink.i.g.e("WVJsBridge", "jsbridge is not init.");
            return;
        }
        f fVarA = a(str);
        if (fVarA != null) {
            fVarA.a = xBHybridWebView;
            com.alibaba.sdk.android.feedback.xblink.h.a.a().a(new e(this, fVarA, xBHybridWebView.getUrl()));
        } else {
            com.alibaba.sdk.android.feedback.xblink.i.g.e("WVJsBridge", "url format error and call canceled. url=" + str);
        }
    }

    public void a(boolean z) {
        this.i = z;
    }

    public synchronized void b() {
        if (!this.m) {
            k.a();
            this.m = true;
        }
    }

    @Override // android.os.Handler.Callback
    public boolean handleMessage(Message message) {
        String str;
        m mVar;
        String str2;
        f fVar = (f) message.obj;
        if (fVar == null) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b("WVJsBridge", "CallMethodContext is null, and do nothing.");
            return false;
        }
        b bVar = new b(fVar.a, fVar.g);
        int i = message.what;
        str = "{}";
        if (i == 0) {
            Object obj = fVar.b;
            com.alibaba.sdk.android.feedback.xblink.i.g.e("WVJsBridge", "WVApiPlugin execute . method: " + fVar.e + ";" + fVar.d);
            if (!((a) obj).a(fVar.e, TextUtils.isEmpty(fVar.f) ? "{}" : fVar.f, bVar)) {
                if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
                    com.alibaba.sdk.android.feedback.xblink.i.g.e("WVJsBridge", "WVApiPlugin execute failed. method: " + fVar.e);
                }
                a(2, fVar);
            }
            return true;
        }
        if (i != 1) {
            if (i == 2) {
                mVar = new m();
                str2 = "HY_NO_HANDLER";
            } else if (i == 3) {
                mVar = new m();
                str2 = "HY_NO_PERMISSION";
            } else {
                if (i != 4) {
                    return false;
                }
                mVar = new m();
                str2 = "HY_CLOSED";
            }
            mVar.a(str2);
            bVar.b(mVar);
            return true;
        }
        Object obj2 = fVar.b;
        try {
            Method method = fVar.c;
            Object[] objArr = new Object[2];
            objArr[0] = bVar;
            if (!TextUtils.isEmpty(fVar.f)) {
                str = fVar.f;
            }
            objArr[1] = str;
            method.invoke(obj2, objArr);
        } catch (Exception e) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b("WVJsBridge", "call method " + fVar.c + " exception. " + e.getMessage());
        }
        return true;
    }
}
