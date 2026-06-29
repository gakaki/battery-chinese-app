package ren.yale.android.cachewebviewlib;

import android.text.TextUtils;
import java.io.IOException;
import okhttp3.Interceptor;
import okhttp3.Request;
import okhttp3.Response;

/* JADX INFO: loaded from: classes2.dex */
class HttpCacheInterceptor implements Interceptor {
    HttpCacheInterceptor() {
    }

    @Override // okhttp3.Interceptor
    public Response intercept(Interceptor.Chain chain) throws IOException {
        Request request = chain.request();
        String strHeader = request.header(WebViewCacheInterceptor.KEY_CACHE);
        Response responseProceed = chain.proceed(request);
        if (!TextUtils.isEmpty(strHeader)) {
            if (strHeader.equals(CacheType.NORMAL.ordinal() + "")) {
                return responseProceed;
            }
        }
        return responseProceed.newBuilder().removeHeader("pragma").removeHeader("Cache-Control").header("Cache-Control", "max-age=3153600000").build();
    }
}
