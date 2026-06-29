.class final Lcom/amap/api/col/3l/d$1;
.super Lcom/amap/api/col/3l/je;
.source "AmapLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/d;->a(Landroid/content/Context;)V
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

    .line 695
    iput-object p1, p0, Lcom/amap/api/col/3l/d$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 1

    .line 698
    invoke-static {}, Lcom/amap/api/col/3l/fm;->l()V

    .line 699
    iget-object v0, p0, Lcom/amap/api/col/3l/d$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/fm;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 700
    iget-object v0, p0, Lcom/amap/api/col/3l/d$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/fm;->f(Landroid/content/Context;)Ljava/lang/String;

    return-void
.end method
