package io.dcloud.feature.weex.adapter.Fresco.imagepipeline;

import android.content.Context;
import com.facebook.imagepipeline.core.ImagePipelineConfig;
import p025dc.squareup.okhttp3.OkHttpClient;

/* JADX INFO: loaded from: classes2.dex */
public class OkHttpImagePipelineConfigFactory {
    public static ImagePipelineConfig.Builder newBuilder(Context context, OkHttpClient okHttpClient) {
        return ImagePipelineConfig.newBuilder(context).setNetworkFetcher(new OkHttpNetworkFetcher(okHttpClient));
    }
}
