package io.dcloud.feature.nativeObj.richtext;

import io.dcloud.feature.nativeObj.richtext.dom.ImgDomElement;
import java.io.InputStream;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public interface IAssets {
    InputStream convert2InputStream(String str);

    float convertHeight(String str, float f);

    float convertWidth(String str, float f);

    int getDefaultColor(boolean z);

    String getOnClickCallBackId();

    float getScale();

    boolean isClick();

    void loadResource(ImgDomElement.AsycLoader asycLoader);

    void setClick(boolean z);

    void setOnClickCallBackId(String str);

    int stringToColor(String str);
}
