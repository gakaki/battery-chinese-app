.class final Lcom/amap/api/col/s/ca$2;
.super Lcom/amap/api/col/s/ey;
.source "DeviceInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/s/ca;->e(Landroid/content/Context;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 701
    iput-object p1, p0, Lcom/amap/api/col/s/ca$2;->a:Landroid/content/Context;

    invoke-direct {p0}, Lcom/amap/api/col/s/ey;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 704
    iget-object v0, p0, Lcom/amap/api/col/s/ca$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/ca;->p(Landroid/content/Context;)Ljava/lang/String;

    .line 705
    invoke-static {}, Lcom/amap/api/col/s/ca;->q()Z

    return-void
.end method
