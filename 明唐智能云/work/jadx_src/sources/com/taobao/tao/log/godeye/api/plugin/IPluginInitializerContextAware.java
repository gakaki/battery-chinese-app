package com.taobao.tao.log.godeye.api.plugin;

import android.app.Application;
import com.taobao.tao.log.godeye.api.control.IGodeye;

/* JADX INFO: loaded from: classes2.dex */
public interface IPluginInitializerContextAware {
    void init(Application application, IGodeye iGodeye);
}
