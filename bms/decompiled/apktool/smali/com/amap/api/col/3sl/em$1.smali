.class final Lcom/amap/api/col/3sl/em$1;
.super Lcom/amap/api/col/3sl/me;
.source "WaterMarkerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/em;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/em;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/em;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/em$1;->a:Lcom/amap/api/col/3sl/em;

    .line 157
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 7

    iget-object v0, p0, Lcom/amap/api/col/3sl/em$1;->a:Lcom/amap/api/col/3sl/em;

    .line 167
    sget-object v1, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_DAY_NAME:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3sl/em;->a(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/em$1;->a:Lcom/amap/api/col/3sl/em;

    .line 168
    sget-object v1, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_NIGHT_NAME:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3sl/em;->a(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/em$1;->a:Lcom/amap/api/col/3sl/em;

    .line 170
    invoke-static {v0}, Lcom/amap/api/col/3sl/em;->a(Lcom/amap/api/col/3sl/em;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "amap_web_logo"

    const-string v3, "md5_day"

    const-string v4, ""

    invoke-static {v0, v1, v3, v4}, Lcom/amap/api/col/3sl/do;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 172
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/em$1;->a:Lcom/amap/api/col/3sl/em;

    .line 173
    invoke-static {v0}, Lcom/amap/api/col/3sl/em;->b(Lcom/amap/api/col/3sl/em;)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v5, "md5_night"

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/em$1;->a:Lcom/amap/api/col/3sl/em;

    invoke-static {v0}, Lcom/amap/api/col/3sl/em;->c(Lcom/amap/api/col/3sl/em;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 175
    sget-object v0, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_DAY_NAME:Ljava/lang/String;

    invoke-static {v0}, Lcom/amap/api/col/3sl/ip;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v6, p0, Lcom/amap/api/col/3sl/em$1;->a:Lcom/amap/api/col/3sl/em;

    .line 177
    invoke-static {v6}, Lcom/amap/api/col/3sl/em;->a(Lcom/amap/api/col/3sl/em;)Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v1, v3, v0}, Lcom/amap/api/col/3sl/do;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 179
    sget-object v0, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_NIGHT_NAME:Ljava/lang/String;

    invoke-static {v0}, Lcom/amap/api/col/3sl/ip;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 180
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/amap/api/col/3sl/em$1;->a:Lcom/amap/api/col/3sl/em;

    .line 181
    invoke-static {v3}, Lcom/amap/api/col/3sl/em;->a(Lcom/amap/api/col/3sl/em;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1, v5, v0}, Lcom/amap/api/col/3sl/do;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/em$1;->a:Lcom/amap/api/col/3sl/em;

    .line 183
    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/em;->d(Z)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/em$1;->a:Lcom/amap/api/col/3sl/em;

    .line 187
    invoke-static {v0}, Lcom/amap/api/col/3sl/em;->a(Lcom/amap/api/col/3sl/em;)Landroid/content/Context;

    move-result-object v0

    const-string v2, "0b718b5f291b09d2b62be725dfb977b3"

    invoke-static {v0, v1, v3, v2}, Lcom/amap/api/col/3sl/do;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/em$1;->a:Lcom/amap/api/col/3sl/em;

    .line 188
    invoke-static {v0}, Lcom/amap/api/col/3sl/em;->a(Lcom/amap/api/col/3sl/em;)Landroid/content/Context;

    move-result-object v0

    const-string v2, "4b1405462a5c910de0e0723ffd96c018"

    invoke-static {v0, v1, v5, v2}, Lcom/amap/api/col/3sl/do;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    return-void
.end method
