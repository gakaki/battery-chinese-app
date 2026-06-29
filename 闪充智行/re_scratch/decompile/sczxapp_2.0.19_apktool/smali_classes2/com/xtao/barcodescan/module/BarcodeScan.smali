.class public Lcom/xtao/barcodescan/module/BarcodeScan;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "BarcodeScan"

.field public static volatile codeFormats:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mCallbackScanResult:Lcom/xtao/barcodescan/module/ScanResultCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/xtao/barcodescan/module/BarcodeScan;->codeFormats:Ljava/util/HashSet;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public scanBarCode(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONObject;Lcom/xtao/barcodescan/module/ScanResultCallback;)V
    .locals 21

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-static {v3}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    iput-object v4, v1, Lcom/xtao/barcodescan/module/BarcodeScan;->mCallbackScanResult:Lcom/xtao/barcodescan/module/ScanResultCallback;

    const-string v0, "showVibrate"

    invoke-virtual {v3, v0}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_0
    move-object v5, v0

    const-string v0, "showBeep"

    invoke-virtual {v3, v0}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    if-nez v0, :cond_1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_1
    move-object v6, v0

    const-string v0, "showPhotoAlbum"

    invoke-virtual {v3, v0}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    if-nez v0, :cond_2

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_2
    move-object v7, v0

    const-string v0, "photoAlbumPickEnable"

    invoke-virtual {v3, v0}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    if-nez v0, :cond_3

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_3
    move-object v8, v0

    const-string v0, "showLightController"

    invoke-virtual {v3, v0}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    if-nez v0, :cond_4

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_4
    move-object v9, v0

    const-string v0, "supportZoom"

    invoke-virtual {v3, v0}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    if-nez v0, :cond_5

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_5
    move-object v10, v0

    const-string v0, "scanColor"

    invoke-virtual {v3, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    const-string v12, "#FF0000"

    if-eqz v11, :cond_6

    move-object v11, v12

    goto :goto_0

    :cond_6
    move-object v11, v0

    :goto_0
    const-string v0, "supportedFormats"

    invoke-virtual {v3, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v13, Lcom/xtao/barcodescan/module/BarcodeScan;->codeFormats:Ljava/util/HashSet;

    invoke-virtual {v13}, Ljava/util/HashSet;->clear()V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_7

    const-string v13, "#"

    invoke-virtual {v0, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    array-length v14, v13

    const/4 v0, 0x0

    const/4 v15, 0x0

    :goto_1
    if-ge v15, v14, :cond_7

    aget-object v0, v13, v15

    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    move/from16 v16, v0

    sget-object v0, Lcom/xtao/barcodescan/module/BarcodeScan;->codeFormats:Ljava/util/HashSet;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v17, v5

    :try_start_1
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    move-object/from16 v17, v5

    :goto_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    sget-object v0, Lcom/xtao/barcodescan/module/BarcodeScan;->codeFormats:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    :goto_3
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v5, v17

    goto :goto_1

    :cond_7
    move-object/from16 v17, v5

    const-string v0, "hintText"

    invoke-virtual {v3, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_8

    const-string/jumbo v0, "\u8bf7\u626b\u4e8c\u7ef4\u7801/\u6761\u5f62\u7801"

    :cond_8
    const-string v5, "hintTextColor"

    invoke-virtual {v3, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_9

    goto :goto_4

    :cond_9
    move-object v12, v5

    :goto_4
    const-string v5, "hintTextSize"

    invoke-virtual {v3, v5}, Lcom/alibaba/fastjson/JSONObject;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-nez v5, :cond_a

    const/16 v5, 0xe

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    :cond_a
    const-string v13, "useScanStarPoint"

    invoke-virtual {v3, v13}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v13

    if-nez v13, :cond_b

    sget-object v13, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_b
    const-string v14, "starPointScanLineColumn"

    invoke-virtual {v3, v14}, Lcom/alibaba/fastjson/JSONObject;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v14

    if-nez v14, :cond_c

    const/16 v14, 0x1e

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    :cond_c
    const-string v15, "starPointScanLineHeight"

    invoke-virtual {v3, v15}, Lcom/alibaba/fastjson/JSONObject;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v15

    if-nez v15, :cond_d

    const/16 v15, 0x12c

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    :cond_d
    move-object/from16 v16, v5

    const-string v5, "fullScreenScan"

    invoke-virtual {v3, v5}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v5

    if-nez v5, :cond_e

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_e
    move-object/from16 v18, v5

    const-string v5, "lightOnHintText"

    invoke-virtual {v3, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v19

    if-eqz v19, :cond_f

    const-string/jumbo v5, "\u6253\u5f00\u95ea\u5149\u706f"

    :cond_f
    move-object/from16 v19, v6

    const-string v6, "lightOffHintText"

    invoke-virtual {v3, v6}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_10

    const-string/jumbo v3, "\u5173\u95ed\u95ea\u5149\u706f"

    :cond_10
    if-eqz v2, :cond_12

    new-instance v6, LOooO0o/OooO00o;

    invoke-direct {v6}, LOooO0o/OooO00o;-><init>()V

    move-object/from16 v20, v7

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 1
    iput-boolean v7, v6, LOooO0o/OooO00o;->OooO0OO:Z

    .line 2
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 3
    iput-boolean v7, v6, LOooO0o/OooO00o;->OooO0O0:Z

    .line 4
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 5
    iput-boolean v7, v6, LOooO0o/OooO00o;->OooO00o:Z

    .line 6
    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 7
    iput-boolean v7, v6, LOooO0o/OooO00o;->OooOOo:Z

    .line 8
    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 9
    iput-boolean v7, v6, LOooO0o/OooO00o;->OooOO0:Z

    .line 10
    iput-object v12, v6, LOooO0o/OooO00o;->OooOO0o:Ljava/lang/String;

    .line 11
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 12
    iput v7, v6, LOooO0o/OooO00o;->OooOOO0:I

    .line 13
    iput-object v0, v6, LOooO0o/OooO00o;->OooOO0O:Ljava/lang/String;

    .line 14
    iput-object v11, v6, LOooO0o/OooO00o;->OooO0Oo:Ljava/lang/String;

    .line 15
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 16
    iput-boolean v0, v6, LOooO0o/OooO00o;->OooOOOO:Z

    .line 17
    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_11

    sget-object v0, LOooO0o/OooO0O0;->OooO0O0:LOooO0o/OooO0O0;

    goto :goto_5

    :cond_11
    sget-object v0, LOooO0o/OooO0O0;->OooO00o:LOooO0o/OooO0O0;

    .line 18
    :goto_5
    iput-object v0, v6, LOooO0o/OooO00o;->OooO0o0:LOooO0o/OooO0O0;

    .line 19
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 20
    iput v0, v6, LOooO0o/OooO00o;->OooO0oo:I

    .line 21
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 22
    iput v0, v6, LOooO0o/OooO00o;->OooO:I

    .line 23
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 24
    iput-boolean v0, v6, LOooO0o/OooO00o;->OooOOO:Z

    .line 25
    iput-object v3, v6, LOooO0o/OooO00o;->OooOOo0:Ljava/lang/String;

    .line 26
    iput-object v5, v6, LOooO0o/OooO00o;->OooOOOo:Ljava/lang/String;

    .line 27
    new-instance v0, LOooO0o/OooO0OO;

    invoke-direct {v0, v6}, LOooO0o/OooO0OO;-><init>(LOooO0o/OooO00o;)V

    .line 28
    new-instance v3, Lcom/xtao/barcodescan/module/BarcodeScan$1;

    invoke-direct {v3, v1, v4}, Lcom/xtao/barcodescan/module/BarcodeScan$1;-><init>(Lcom/xtao/barcodescan/module/BarcodeScan;Lcom/xtao/barcodescan/module/ScanResultCallback;)V

    new-instance v4, Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const-class v6, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    invoke-direct {v4, v5, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "INTENT_KEY_CONFIG_MODEL"

    invoke-virtual {v4, v5, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    new-instance v5, LOooO0Oo/OooO00o;

    invoke-direct {v5, v2}, LOooO0Oo/OooO00o;-><init>(Landroid/app/Activity;)V

    .line 29
    iget-object v5, v5, LOooO0Oo/OooO00o;->OooO00o:LOooO0Oo/OooO0OO;

    invoke-virtual {v5, v4, v3}, LOooO0Oo/OooO0OO;->OooO00o(Landroid/content/Intent;LOooO0Oo/OooO0O0;)V

    .line 30
    iget v0, v0, LOooO0o/OooO0OO;->OooO:I

    const v3, 0x10a0001

    .line 31
    invoke-virtual {v2, v0, v3}, Landroid/app/Activity;->overridePendingTransition(II)V

    :cond_12
    return-void
.end method

.method public scanBarCode(Landroid/app/Activity;Ljava/lang/String;Lcom/xtao/barcodescan/module/ScanResultCallback;)V
    .locals 1

    .line 32
    new-instance v0, Lcom/xtao/barcodescan/module/BarcodeScan$2;

    invoke-direct {v0, p0, p2, p1, p3}, Lcom/xtao/barcodescan/module/BarcodeScan$2;-><init>(Lcom/xtao/barcodescan/module/BarcodeScan;Ljava/lang/String;Landroid/app/Activity;Lcom/xtao/barcodescan/module/ScanResultCallback;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
