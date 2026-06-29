.class Lcom/ali/telescope/internal/plugins/g/b$b;
.super Ljava/lang/Object;
.source "SmoothPlugin.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/g/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/g/b;

.field t:I


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/g/b;I)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$b;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 174
    iput p2, p0, Lcom/ali/telescope/internal/plugins/g/b$b;->t:I

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 5

    .line 179
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$b;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget v0, v0, Lcom/ali/telescope/internal/plugins/g/b;->s:I

    iget v1, p0, Lcom/ali/telescope/internal/plugins/g/b$b;->t:I

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    return v2

    .line 182
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v3, 0xf4240

    div-long/2addr v0, v3

    .line 184
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/g/b$b;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-virtual {v3, v0, v1}, Lcom/ali/telescope/internal/plugins/g/b;->c(J)V

    return v2
.end method
