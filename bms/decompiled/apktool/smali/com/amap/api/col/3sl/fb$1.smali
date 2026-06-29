.class final Lcom/amap/api/col/3sl/fb$1;
.super Ljava/lang/Object;
.source "PluginContext.java"

# interfaces
.implements Landroid/view/LayoutInflater$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/fb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/fb;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/fb;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/fb$1;->a:Lcom/amap/api/col/3sl/fb;

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/fb$1;->a:Lcom/amap/api/col/3sl/fb;

    .line 76
    invoke-static {v0, p1, p2, p3}, Lcom/amap/api/col/3sl/fb;->a(Lcom/amap/api/col/3sl/fb;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
