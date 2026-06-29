.class public final enum Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;
.super Ljava/lang/Enum;
.source "Approximator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/mikephil/charting/data/filter/Approximator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ApproximatorType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DOUGLAS_PEUCKER:Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

.field private static final synthetic ENUM$VALUES:[Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

.field public static final enum NONE:Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 34
    new-instance v0, Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1}, Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;->NONE:Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

    new-instance v0, Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

    const/4 v2, 0x1

    const-string v3, "DOUGLAS_PEUCKER"

    invoke-direct {v0, v3, v2}, Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;->DOUGLAS_PEUCKER:Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

    .line 33
    sget-object v4, Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;->NONE:Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

    aput-object v4, v3, v1

    aput-object v0, v3, v2

    sput-object v3, Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;->ENUM$VALUES:[Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;
    .locals 1

    .line 1
    const-class v0, Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

    return-object p0
.end method

.method public static values()[Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;
    .locals 4

    .line 1
    sget-object v0, Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;->ENUM$VALUES:[Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

    array-length v1, v0

    new-array v2, v1, [Lcom/github/mikephil/charting/data/filter/Approximator$ApproximatorType;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
