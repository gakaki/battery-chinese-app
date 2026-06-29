.class public Lio/dcloud/common/util/ShortcutCreateUtil;
.super Ljava/lang/Object;


# static fields
.field private static final DEFALT_VALUE:Z = true

.field public static final TAG:Ljava/lang/String; = "ShortcutCreateUtil"

.field private static deletePackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static disablePackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static duplicatePackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static hasToastTipPackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static noToastTipPackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static selfDisablePackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static systemLauncher:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static thirdDisablePackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 20

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    .line 5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    .line 9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->disablePackages:Ljava/util/List;

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->deletePackages:Ljava/util/List;

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->duplicatePackages:Ljava/util/List;

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v1, "com.miui.home"

    .line 37
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v2, "com.miui.mihome2"

    .line 38
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v3, "com.htc.launcher"

    .line 40
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v4, "com.huawei.launcher2"

    .line 42
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v5, "com.zte.mifavor.launcher"

    .line 44
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v6, "com.cyanogenmod.trebuchet"

    .line 46
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v7, "com.lenovo.launcher"

    .line 48
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v8, "com.you.launcher"

    .line 50
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v8, "com.android.launcher3"

    .line 52
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v9, "com.meizu.flyme.easylauncher"

    .line 53
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v9, "com.meizu.flyme.launcher"

    .line 54
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v9, "com.ztemt.launcher"

    .line 56
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v9, "cn.nubia.launcher"

    .line 58
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v9, "com.zte.lqsoft.launcher"

    .line 60
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v9, "com.yulong.android.launcher3"

    .line 62
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    const-string v10, "com.google.android.googlequicksearchbox"

    .line 64
    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    const-string v10, "com.android.launcher"

    .line 70
    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    const-string v11, "com.android.launcher2"

    .line 71
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    const-string v12, "com.oppo.launcher"

    .line 73
    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    const-string v13, "com.dianxinos.dxhome"

    .line 75
    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    const-string v13, "com.xsg.launcher"

    .line 77
    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    const-string v13, "com.sec.android.app.launcher"

    .line 79
    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    const-string v14, "com.sec.android.app.twlauncher"

    .line 80
    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    const-string v15, "com.qihoo360.launcher"

    .line 82
    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    const-string v15, "com.huawei.android.launcher"

    .line 84
    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    move-object/from16 v16, v9

    const-string v9, "com.sonyericsson.home"

    .line 86
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    move-object/from16 v17, v8

    const-string v8, "com.nd.android.pandahome2"

    .line 91
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.gau.go.launcherex"

    .line 93
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.Dean.launcher"

    .line 95
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.moxiu.launcher"

    .line 97
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.tencent.launcher"

    .line 99
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.apusapps.launcher"

    .line 101
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.baoruan.launcher2"

    .line 103
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.lx.launcher"

    .line 105
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.ltp.launcherpad"

    .line 107
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.zui.launcher"

    .line 109
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.lewa.launcher5"

    .line 111
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.mycheering.launcher"

    .line 113
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    const-string v8, "com.jeejen.family"

    .line 115
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    const-string v8, "com.smartisanos.launcher"

    .line 120
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    .line 124
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    move-object/from16 v18, v8

    const-string v8, "com.bbk.launcher2"

    .line 126
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    const-string v8, "com.oneplus.hydrogen.launcher"

    .line 134
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    move-object/from16 v19, v8

    const-string v8, "com.sonyericsson.setupwizard"

    .line 138
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    const-string v8, "com.gionee.navil"

    .line 140
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    const-string v8, "com.sec.android.app.easylauncher"

    .line 142
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    const-string v8, "com.nbbsw.launcherdoov"

    .line 144
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    const-string v8, "com.huaqin.launcherEx"

    .line 146
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    const-string v8, "com.ibingo.launcher"

    .line 148
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->deletePackages:Ljava/util/List;

    .line 155
    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->deletePackages:Ljava/util/List;

    .line 156
    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->deletePackages:Ljava/util/List;

    .line 158
    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->deletePackages:Ljava/util/List;

    .line 160
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->deletePackages:Ljava/util/List;

    .line 162
    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->deletePackages:Ljava/util/List;

    .line 163
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 168
    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 169
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 171
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 172
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 174
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 176
    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 177
    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 178
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 180
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 182
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 184
    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 186
    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 188
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    .line 190
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    move-object/from16 v3, v17

    .line 192
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    move-object/from16 v3, v16

    .line 194
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    move-object/from16 v5, v19

    .line 196
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    move-object/from16 v5, v18

    .line 198
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->duplicatePackages:Ljava/util/List;

    .line 203
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->duplicatePackages:Ljava/util/List;

    .line 204
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->duplicatePackages:Ljava/util/List;

    .line 205
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->duplicatePackages:Ljava/util/List;

    .line 206
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->duplicatePackages:Ljava/util/List;

    .line 207
    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->duplicatePackages:Ljava/util/List;

    .line 208
    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->duplicatePackages:Ljava/util/List;

    .line 210
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static canCreateShortcut(Landroid/content/Context;)Z
    .locals 5

    .line 1
    invoke-static {p0}, Lio/dcloud/common/util/LauncherUtil;->getLauncherPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 3
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string v0, "com.android.launcher3"

    .line 9
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 10
    invoke-static {}, Lio/dcloud/common/util/ShortcutCreateUtil;->getBrand()Ljava/lang/String;

    move-result-object v2

    const-string v4, "vivo"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v3

    .line 14
    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    sget-object v2, Lio/dcloud/common/adapter/util/MobilePhoneModel;->SMARTISAN:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 17
    :cond_2
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    sget-object v2, Lio/dcloud/common/adapter/util/MobilePhoneModel;->COOLPAD:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "com.yulong.android.launcher3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    return v3

    .line 20
    :cond_3
    invoke-static {}, Lio/dcloud/common/util/ShortcutCreateUtil;->getHasTipPackageList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 21
    invoke-static {}, Lio/dcloud/common/util/ShortcutCreateUtil;->getNoTipPackageList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    .line 25
    :cond_4
    invoke-static {}, Lio/dcloud/common/util/ShortcutCreateUtil;->getDisablePackageList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    return v3

    :cond_5
    :goto_0
    return v1
.end method

.method public static getBrand()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    return-object v0
.end method

.method private static getDisablePackageList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->disablePackages:Ljava/util/List;

    .line 1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->disablePackages:Ljava/util/List;

    sget-object v1, Lio/dcloud/common/util/ShortcutCreateUtil;->selfDisablePackages:Ljava/util/List;

    .line 2
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->disablePackages:Ljava/util/List;

    sget-object v1, Lio/dcloud/common/util/ShortcutCreateUtil;->thirdDisablePackages:Ljava/util/List;

    .line 3
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->disablePackages:Ljava/util/List;

    return-object v0
.end method

.method private static getDuplicatePackages()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->duplicatePackages:Ljava/util/List;

    return-object v0
.end method

.method private static getHasTipPackageList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->hasToastTipPackages:Ljava/util/List;

    return-object v0
.end method

.method private static getNoTipPackageList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->noToastTipPackages:Ljava/util/List;

    return-object v0
.end method

.method private static getSystemLauncherList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->systemLauncher:Ljava/util/List;

    return-object v0
.end method

.method public static isDeleteLaucher(Landroid/content/Context;)Z
    .locals 1

    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->deletePackages:Ljava/util/List;

    .line 1
    invoke-static {p0}, Lio/dcloud/common/util/LauncherUtil;->getLauncherPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isDisableShort(Landroid/content/Context;)Z
    .locals 5

    .line 1
    invoke-static {p0}, Lio/dcloud/common/util/LauncherUtil;->getLauncherPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.bbk.launcher2"

    .line 3
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x15

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v2, :cond_0

    return v3

    :cond_0
    const-string v1, "com.oppo.launcher"

    .line 7
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v2, :cond_1

    return v4

    :cond_1
    const-string v1, "com.android.launcher3"

    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    sget-object v2, Lio/dcloud/common/adapter/util/MobilePhoneModel;->SMARTISAN:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v3

    .line 13
    :cond_2
    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    sget-object v2, Lio/dcloud/common/adapter/util/MobilePhoneModel;->MEIZU:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v3

    .line 16
    :cond_3
    sget-object v2, Lio/dcloud/common/adapter/util/MobilePhoneModel;->COOLPAD:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "com.yulong.android.launcher3"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    return v4

    .line 19
    :cond_4
    invoke-static {p0}, Lio/dcloud/common/adapter/util/MobilePhoneModel;->isSpecialPhone(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_5

    return v3

    .line 23
    :cond_5
    invoke-static {}, Lio/dcloud/common/util/ShortcutCreateUtil;->getDisablePackageList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isDuplicateLauncher(Landroid/content/Context;)Z
    .locals 2

    .line 1
    invoke-static {p0}, Lio/dcloud/common/util/LauncherUtil;->getLauncherPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.android.launcher3"

    .line 3
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    sget-object v1, Lio/dcloud/common/adapter/util/MobilePhoneModel;->SMARTISAN:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    sget-object v0, Lio/dcloud/common/util/ShortcutCreateUtil;->duplicatePackages:Ljava/util/List;

    .line 6
    invoke-static {p0}, Lio/dcloud/common/util/LauncherUtil;->getLauncherPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isSystemLauncher(Landroid/content/Context;)Z
    .locals 1

    .line 1
    invoke-static {}, Lio/dcloud/common/util/ShortcutCreateUtil;->getSystemLauncherList()Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lio/dcloud/common/util/LauncherUtil;->getLauncherPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static needToast(Landroid/content/Context;)Z
    .locals 1

    .line 1
    invoke-static {}, Lio/dcloud/common/util/ShortcutCreateUtil;->getNoTipPackageList()Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lio/dcloud/common/util/LauncherUtil;->getLauncherPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
