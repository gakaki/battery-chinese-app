.class final Lcom/amap/api/col/3sl/il$2;
.super Lcom/amap/api/col/3sl/me;
.source "DeviceInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/il;->e(Landroid/content/Context;)Ljava/lang/String;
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

    iput-object p1, p0, Lcom/amap/api/col/3sl/il$2;->a:Landroid/content/Context;

    .line 707
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/il$2;->a:Landroid/content/Context;

    .line 710
    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->u(Landroid/content/Context;)Ljava/lang/String;

    .line 711
    invoke-static {}, Lcom/amap/api/col/3sl/il;->r()Z

    return-void
.end method
