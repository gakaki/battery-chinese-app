.class final Lcom/autonavi/base/amap/mapcore/AeUtil$1;
.super Lcom/amap/api/col/3sl/me;
.source "AeUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/autonavi/base/amap/mapcore/AeUtil;->initResource(Landroid/content/Context;)Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$currentPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/base/amap/mapcore/AeUtil$1;->val$currentPath:Ljava/lang/String;

    iput-object p2, p0, Lcom/autonavi/base/amap/mapcore/AeUtil$1;->val$context:Landroid/content/Context;

    .line 128
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 2

    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/AeUtil$1;->val$currentPath:Ljava/lang/String;

    iget-object v1, p0, Lcom/autonavi/base/amap/mapcore/AeUtil$1;->val$context:Landroid/content/Context;

    .line 131
    invoke-static {v0, v1}, Lcom/autonavi/base/amap/mapcore/AeUtil;->access$000(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method
