.class public interface abstract Lc/t/m/g/v2;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static final a:Lc/t/m/g/v2;

.field public static final b:Lc/t/m/g/v2;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lc/t/m/g/w2;

    invoke-direct {v0}, Lc/t/m/g/w2;-><init>()V

    sput-object v0, Lc/t/m/g/v2;->a:Lc/t/m/g/v2;

    .line 2
    new-instance v0, Lc/t/m/g/t2;

    invoke-direct {v0}, Lc/t/m/g/t2;-><init>()V

    sput-object v0, Lc/t/m/g/v2;->b:Lc/t/m/g/v2;

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/lang/String;[BLc/t/m/g/u2;)Landroid/os/Bundle;
.end method
