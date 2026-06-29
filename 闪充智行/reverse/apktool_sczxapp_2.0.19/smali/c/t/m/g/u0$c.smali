.class public Lc/t/m/g/u0$c;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/u0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public a:Lc/t/m/g/u0$a;

.field public b:I


# direct methods
.method public constructor <init>(ILc/t/m/g/u0$a;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p2, p0, Lc/t/m/g/u0$c;->a:Lc/t/m/g/u0$a;

    .line 4
    iput p3, p0, Lc/t/m/g/u0$c;->b:I

    return-void
.end method
