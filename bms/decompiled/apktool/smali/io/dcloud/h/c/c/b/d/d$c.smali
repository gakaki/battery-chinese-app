.class Lio/dcloud/h/c/c/b/d/d$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/h/c/c/b/d/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# static fields
.field private static final a:Lio/dcloud/h/c/c/b/d/d;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lio/dcloud/h/c/c/b/d/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/dcloud/h/c/c/b/d/d;-><init>(Lio/dcloud/h/c/c/b/d/d$a;)V

    sput-object v0, Lio/dcloud/h/c/c/b/d/d$c;->a:Lio/dcloud/h/c/c/b/d/d;

    return-void
.end method

.method static synthetic a()Lio/dcloud/h/c/c/b/d/d;
    .locals 1

    sget-object v0, Lio/dcloud/h/c/c/b/d/d$c;->a:Lio/dcloud/h/c/c/b/d/d;

    return-object v0
.end method
