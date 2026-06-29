package com.alibaba.sdk.android.logger.interceptor;

import com.alibaba.sdk.android.logger.LogLevel;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class InterceptorManager {
    private ArrayList<ILogInterceptor> a = new ArrayList<>();
    private ArrayList<c> b = new ArrayList<>();
    private a c;
    private b d;

    public InterceptorManager(a aVar, b bVar) {
        this.c = aVar;
        this.d = bVar;
    }

    public InterceptorManager a() {
        InterceptorManager interceptorManager = new InterceptorManager(this.c, this.d);
        interceptorManager.a.addAll(this.a);
        interceptorManager.b.addAll(this.b);
        return interceptorManager;
    }

    public void a(LogLevel logLevel, String str, Object[] objArr) {
        toNextLogInterceptor(-1, logLevel, str, objArr);
    }

    public void a(ILogInterceptor iLogInterceptor) {
        this.a.add(iLogInterceptor);
    }

    public void a(c cVar) {
        this.b.add(cVar);
    }

    public void toNextLogInterceptor(int i, LogLevel logLevel, String str, Object[] objArr) {
        int i2 = i + 1;
        if (i2 >= this.a.size()) {
            this.c.handle(this, i2, logLevel, str, objArr);
        } else {
            this.a.get(i2).handle(this, i2, logLevel, str, objArr);
        }
    }

    public void toNextLoggerInterceptor(int i, LogLevel logLevel, String str, String str2) {
        int i2 = i + 1;
        if (i2 >= this.b.size()) {
            this.d.a(this, i2, logLevel, str, str2);
        } else {
            this.b.get(i2).a(this, i2, logLevel, str, str2);
        }
    }
}
