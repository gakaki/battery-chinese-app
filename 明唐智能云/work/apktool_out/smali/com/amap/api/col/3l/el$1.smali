.class final Lcom/amap/api/col/3l/el$1;
.super Lcom/amap/api/col/3l/je;
.source "WaterMarkerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/el;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/el;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/el;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/amap/api/col/3l/el$1;->a:Lcom/amap/api/col/3l/el;

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 7

    .line 167
    iget-object v0, p0, Lcom/amap/api/col/3l/el$1;->a:Lcom/amap/api/col/3l/el;

    sget-object v1, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_DAY_NAME:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3l/el;->a(Ljava/lang/String;I)V

    .line 168
    iget-object v0, p0, Lcom/amap/api/col/3l/el$1;->a:Lcom/amap/api/col/3l/el;

    sget-object v1, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_NIGHT_NAME:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3l/el;->a(Ljava/lang/String;I)V

    .line 170
    iget-object v0, p0, Lcom/amap/api/col/3l/el$1;->a:Lcom/amap/api/col/3l/el;

    invoke-static {v0}, Lcom/amap/api/col/3l/el;->a(Lcom/amap/api/col/3l/el;)Landroid/content/Context;

    move-result-object v0

    const-string v1, ""

    const-string v3, "md5_day"

    const-string v4, "amap_web_logo"

    invoke-static {v0, v4, v3, v1}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 172
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 173
    iget-object v0, p0, Lcom/amap/api/col/3l/el$1;->a:Lcom/amap/api/col/3l/el;

    invoke-static {v0}, Lcom/amap/api/col/3l/el;->b(Lcom/amap/api/col/3l/el;)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v5, "md5_night"

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/el$1;->a:Lcom/amap/api/col/3l/el;

    invoke-static {v0}, Lcom/amap/api/col/3l/el;->c(Lcom/amap/api/col/3l/el;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 175
    sget-object v0, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_DAY_NAME:Ljava/lang/String;

    invoke-static {v0}, Lcom/amap/api/col/3l/fq;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 177
    iget-object v6, p0, Lcom/amap/api/col/3l/el$1;->a:Lcom/amap/api/col/3l/el;

    invoke-static {v6}, Lcom/amap/api/col/3l/el;->a(Lcom/amap/api/col/3l/el;)Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v4, v3, v0}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 179
    sget-object v0, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_NIGHT_NAME:Ljava/lang/String;

    invoke-static {v0}, Lcom/amap/api/col/3l/fq;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 180
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 181
    iget-object v1, p0, Lcom/amap/api/col/3l/el$1;->a:Lcom/amap/api/col/3l/el;

    invoke-static {v1}, Lcom/amap/api/col/3l/el;->a(Lcom/amap/api/col/3l/el;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v4, v5, v0}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 183
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/el$1;->a:Lcom/amap/api/col/3l/el;

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/el;->d(Z)V

    return-void

    .line 187
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/el$1;->a:Lcom/amap/api/col/3l/el;

    invoke-static {v0}, Lcom/amap/api/col/3l/el;->a(Lcom/amap/api/col/3l/el;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "0b718b5f291b09d2b62be725dfb977b3"

    invoke-static {v0, v4, v3, v1}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 188
    iget-object v0, p0, Lcom/amap/api/col/3l/el$1;->a:Lcom/amap/api/col/3l/el;

    invoke-static {v0}, Lcom/amap/api/col/3l/el;->a(Lcom/amap/api/col/3l/el;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "4b1405462a5c910de0e0723ffd96c018"

    invoke-static {v0, v4, v5, v1}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    return-void
.end method
