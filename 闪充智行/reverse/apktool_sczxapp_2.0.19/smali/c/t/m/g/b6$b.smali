.class public Lc/t/m/g/b6$b;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/b6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lc/t/m/g/z5;",
            ">;"
        }
    .end annotation
.end field

.field public b:Z

.field public c:Landroid/location/Location;

.field public d:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/b6$b;->a:Ljava/util/List;

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lc/t/m/g/b6$b;->b:Z

    const/4 v1, 0x0

    .line 19
    iput-object v1, p0, Lc/t/m/g/b6$b;->c:Landroid/location/Location;

    .line 28
    iput-boolean v0, p0, Lc/t/m/g/b6$b;->d:Z

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/b6$b;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lc/t/m/g/b6$b;->b:Z

    const/4 v1, 0x0

    .line 3
    iput-object v1, p0, Lc/t/m/g/b6$b;->c:Landroid/location/Location;

    .line 4
    iput-boolean v0, p0, Lc/t/m/g/b6$b;->d:Z

    return-void
.end method
