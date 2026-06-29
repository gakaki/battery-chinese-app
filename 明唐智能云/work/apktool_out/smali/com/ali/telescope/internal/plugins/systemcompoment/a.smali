.class public Lcom/ali/telescope/internal/plugins/systemcompoment/a;
.super Ljava/lang/Object;
.source "ActivityThreadData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/systemcompoment/a$e;,
        Lcom/ali/telescope/internal/plugins/systemcompoment/a$b;,
        Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;,
        Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;,
        Lcom/ali/telescope/internal/plugins/systemcompoment/a$d;
    }
.end annotation


# static fields
.field private static e:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "android.app.ActivityThread"

    .line 23
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a;->e:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 25
    invoke-virtual {v0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method
