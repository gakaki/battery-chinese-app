package io.dcloud.common.ui.Info;

import io.dcloud.common.DHInterface.IReflectAble;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class AndroidPrivacyResponse implements IReflectAble {
    public String buttonAccept;
    public String buttonRefuse;
    public String message;
    public String prompt;
    public String title;
    public String version;
    public String hrefLoader = "default";
    public boolean backToExit = false;
    public SecondDTO second = new SecondDTO();
    public StylesDTO styles = new StylesDTO();
    public disagreeModeDTO disagreeMode = new disagreeModeDTO();

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    public static class SecondDTO implements IReflectAble {
        public String buttonAccept;
        public String buttonRefuse;
        public String message;
        public String title;
    }

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    public static class StylesDTO implements IReflectAble {
        public String backgroundColor;
        public String borderRadius;
        public ButtonAcceptDTO buttonAccept;
        public ButtonRefuseDTO buttonRefuse;
        public ButtonRefuseDTO buttonVisitor;
        public ContentDTO content;
        public TitleDTO title;

        /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
        public static class ButtonAcceptDTO implements IReflectAble {
            public String color;
        }

        /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
        public static class ButtonRefuseDTO implements IReflectAble {
            public String color;
        }

        /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
        public static class ContentDTO implements IReflectAble {
            public String color;
        }

        /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
        public static class TitleDTO implements IReflectAble {
            public String color;
        }
    }

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    public static class disagreeModeDTO implements IReflectAble {
        public boolean support = false;
        public boolean loadNativePlugins = true;
        public boolean visitorEntry = false;
        public boolean showAlways = false;
    }
}
