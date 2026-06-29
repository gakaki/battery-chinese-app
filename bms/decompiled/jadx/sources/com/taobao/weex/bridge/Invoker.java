package com.taobao.weex.bridge;

import java.lang.reflect.Type;

/* JADX INFO: loaded from: classes2.dex */
public interface Invoker {
    Type[] getParameterTypes();

    Object invoke(Object obj, Object... objArr);

    boolean isRunOnUIThread();
}
