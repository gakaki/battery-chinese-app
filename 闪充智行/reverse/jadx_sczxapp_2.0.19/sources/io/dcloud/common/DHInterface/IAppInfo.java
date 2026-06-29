package io.dcloud.common.DHInterface;

import android.app.Activity;
import io.dcloud.common.adapter.util.ViewRect;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public interface IAppInfo extends IType_IntValue, IType_Layout_Changed {
    void clearMaskLayerCount();

    Activity getActivity();

    ViewRect getAppViewRect();

    @Override // io.dcloud.common.DHInterface.IType_IntValue
    /* synthetic */ int getInt(int i);

    int getMaskLayerCount();

    IOnCreateSplashView getOnCreateSplashView();

    int getRequestedOrientation();

    boolean isFullScreen();

    boolean isVerticalScreen();

    IWebAppRootView obtainWebAppRootView();

    void setFullScreen(boolean z);

    void setMaskLayer(boolean z);

    void setOnCreateSplashView(IOnCreateSplashView iOnCreateSplashView);

    void setRequestedOrientation(int i);

    void setRequestedOrientation(String str);

    void setWebAppRootView(IWebAppRootView iWebAppRootView);

    void updateScreenInfo(int i);
}
