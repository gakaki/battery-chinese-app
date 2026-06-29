package com.taobao.tao.log.godeye.core;

import com.alibaba.fastjson.JSONObject;
import com.taobao.tao.log.godeye.api.file.FileUploadListener;

/* JADX INFO: loaded from: classes2.dex */
public interface GodEyeReponse {
    void execute(String str, String str2, JSONObject jSONObject, String str3, String str4, String str5);

    void sendFile(String str, String str2, FileUploadListener fileUploadListener);
}
