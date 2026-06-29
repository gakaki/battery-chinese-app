.class public Lcom/mtxny/ibms/constant/OtherConstant;
.super Ljava/lang/Object;
.source "OtherConstant.java"


# static fields
.field public static final BANNER_URL:Ljava/lang/String; = "http://tools.mtbms.com/btApkTools/banner.txt"

.field public static final DEFAULT_DIRECTORY_PATH:Ljava/lang/String;

.field public static final EN_US:Ljava/lang/String; = "en_US"

.field public static final IMG_MAX_SIZE:I = 0x4b000

.field public static final KEY_BAR_HEICHT:Ljava/lang/String; = "KEY_BAR_HEICHT"

.field public static final KEY_GETTUI_CID:Ljava/lang/String; = "KEY_GETTUI_CID"

.field public static final KEY_PGS_LAT:Ljava/lang/String; = "KEY_PGS_LAT"

.field public static final KEY_PGS_LNG:Ljava/lang/String; = "KEY_PGS_LNG"

.field public static final STR_SEARCH_LIST:Ljava/lang/String; = "str_search_list"

.field public static final ZH_CN:Ljava/lang/String; = "zh_CN"

.field public static final ZH_HK:Ljava/lang/String; = "zh_HK"

.field public static fourGProduct:Ljava/lang/String;

.field public static fourGStringUrl:Ljava/lang/String;

.field public static showAgreement:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    .line 24
    invoke-virtual {v1}, Lcom/mtxny/ibms/BaseApplication;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mtxny/ibms/util/CommonUtils;->getPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/constant/OtherConstant;->DEFAULT_DIRECTORY_PATH:Ljava/lang/String;

    const-string v0, ""

    .line 28
    sput-object v0, Lcom/mtxny/ibms/constant/OtherConstant;->fourGProduct:Ljava/lang/String;

    const-string v0, "http://www.catchage.com/testtools/mtbms_mcustring.txt"

    .line 29
    sput-object v0, Lcom/mtxny/ibms/constant/OtherConstant;->fourGStringUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 35
    sput-boolean v0, Lcom/mtxny/ibms/constant/OtherConstant;->showAgreement:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
