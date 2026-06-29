.class final Lcom/amap/api/col/3sl/d$1;
.super Lcom/amap/api/col/3sl/me;
.source "AmapLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/d;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/d$1;->a:Landroid/content/Context;

    .line 755
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 1

    .line 758
    invoke-static {}, Lcom/amap/api/col/3sl/il;->l()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d$1;->a:Landroid/content/Context;

    .line 759
    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->a(Landroid/content/Context;)Ljava/lang/String;

    iget-object v0, p0, Lcom/amap/api/col/3sl/d$1;->a:Landroid/content/Context;

    .line 760
    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->f(Landroid/content/Context;)Ljava/lang/String;

    return-void
.end method
