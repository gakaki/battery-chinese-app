.class final Lcom/amap/api/maps/model/animation/Animation$a;
.super Ljava/lang/Object;
.source "Animation.java"

# interfaces
.implements Lcom/amap/api/maps/model/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/model/animation/Animation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/maps/model/animation/Animation;

.field private final b:Lcom/amap/api/col/3sl/me;

.field private final c:Lcom/amap/api/col/3sl/me;


# direct methods
.method private constructor <init>(Lcom/amap/api/maps/model/animation/Animation;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V
    .locals 1

    iput-object p1, p0, Lcom/amap/api/maps/model/animation/Animation$a;->a:Lcom/amap/api/maps/model/animation/Animation;

    .line 384
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 385
    new-instance v0, Lcom/amap/api/maps/model/animation/Animation$a$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/maps/model/animation/Animation$a$1;-><init>(Lcom/amap/api/maps/model/animation/Animation$a;Lcom/amap/api/maps/model/animation/Animation;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/Animation$a;->b:Lcom/amap/api/col/3sl/me;

    .line 397
    new-instance v0, Lcom/amap/api/maps/model/animation/Animation$a$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/maps/model/animation/Animation$a$2;-><init>(Lcom/amap/api/maps/model/animation/Animation$a;Lcom/amap/api/maps/model/animation/Animation;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/Animation$a;->c:Lcom/amap/api/col/3sl/me;

    return-void
.end method

.method synthetic constructor <init>(Lcom/amap/api/maps/model/animation/Animation;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;B)V
    .locals 0

    .line 380
    invoke-direct {p0, p1, p2}, Lcom/amap/api/maps/model/animation/Animation$a;-><init>(Lcom/amap/api/maps/model/animation/Animation;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd()V
    .locals 2

    .line 418
    invoke-static {}, Lcom/amap/api/col/3sl/dw;->a()Lcom/amap/api/col/3sl/dw;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/maps/model/animation/Animation$a;->c:Lcom/amap/api/col/3sl/me;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/dw;->a(Lcom/amap/api/col/3sl/me;)V

    return-void
.end method

.method public final onAnimationStart()V
    .locals 2

    .line 413
    invoke-static {}, Lcom/amap/api/col/3sl/dw;->a()Lcom/amap/api/col/3sl/dw;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/maps/model/animation/Animation$a;->b:Lcom/amap/api/col/3sl/me;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/dw;->a(Lcom/amap/api/col/3sl/me;)V

    return-void
.end method
