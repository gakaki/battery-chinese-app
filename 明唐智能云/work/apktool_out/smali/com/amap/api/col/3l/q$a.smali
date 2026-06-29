.class final Lcom/amap/api/col/3l/q$a;
.super Ljava/lang/Object;
.source "AmapDelegateListenerManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field public b:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field final synthetic c:Lcom/amap/api/col/3l/q;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3l/q;)V
    .locals 0

    .line 14
    iput-object p1, p0, Lcom/amap/api/col/3l/q$a;->c:Lcom/amap/api/col/3l/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/q$a;->a:Ljava/util/List;

    const/4 p1, 0x0

    .line 16
    iput-object p1, p0, Lcom/amap/api/col/3l/q$a;->b:Ljava/lang/Object;

    return-void
.end method
