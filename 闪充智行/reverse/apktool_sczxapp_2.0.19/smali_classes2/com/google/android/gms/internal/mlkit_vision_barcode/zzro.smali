.class public final enum Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;
.super Ljava/lang/Enum;
.source "com.google.android.gms:play-services-mlkit-barcode-scanning@@18.3.1"

# interfaces
.implements Lcom/google/android/gms/internal/mlkit_vision_barcode/zzfc;


# static fields
.field public static final enum zza:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zzb:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zzc:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zzd:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zze:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zzf:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zzg:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zzh:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zzi:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zzj:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zzk:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zzl:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field public static final enum zzm:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

.field private static final synthetic zzn:[Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;


# instance fields
.field private final zzo:I


# direct methods
.method static constructor <clinit>()V
    .locals 27

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    const-string v1, "TYPE_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zza:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v1, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    .line 2
    const-string v3, "TYPE_CONTACT_INFO"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzb:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v3, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    .line 3
    const-string v5, "TYPE_EMAIL"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzc:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v5, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    .line 4
    const-string v7, "TYPE_ISBN"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzd:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v7, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    .line 5
    const-string v9, "TYPE_PHONE"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zze:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v9, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    .line 6
    const-string v11, "TYPE_PRODUCT"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzf:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v11, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    .line 7
    const-string v13, "TYPE_SMS"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v14}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzg:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v13, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    .line 8
    const-string v15, "TYPE_TEXT"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2, v2}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzh:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v15, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    const/16 v17, 0x7

    .line 9
    const-string v2, "TYPE_URL"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4, v4}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v15, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzi:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v2, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    const/16 v19, 0x8

    .line 10
    const-string v4, "TYPE_WIFI"

    const/16 v20, 0x2

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6, v6}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzj:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v4, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    const/16 v21, 0x9

    .line 11
    const-string v6, "TYPE_GEO"

    const/16 v22, 0x3

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8, v8}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzk:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v6, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    const/16 v23, 0xa

    .line 12
    const-string v8, "TYPE_CALENDAR_EVENT"

    const/16 v24, 0x4

    const/16 v10, 0xb

    invoke-direct {v6, v8, v10, v10}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzl:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    new-instance v8, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    const/16 v25, 0xb

    .line 13
    const-string v10, "TYPE_DRIVER_LICENSE"

    const/16 v26, 0x5

    const/16 v12, 0xc

    invoke-direct {v8, v10, v12, v12}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzm:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    const/16 v10, 0xd

    new-array v10, v10, [Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    aput-object v0, v10, v16

    aput-object v1, v10, v18

    aput-object v3, v10, v20

    aput-object v5, v10, v22

    aput-object v7, v10, v24

    aput-object v9, v10, v26

    aput-object v11, v10, v14

    aput-object v13, v10, v17

    aput-object v15, v10, v19

    aput-object v2, v10, v21

    aput-object v4, v10, v23

    aput-object v6, v10, v25

    aput-object v8, v10, v12

    sput-object v10, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzn:[Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzo:I

    return-void
.end method

.method public static values()[Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;
    .locals 1

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzn:[Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    invoke-virtual {v0}, [Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;

    return-object v0
.end method


# virtual methods
.method public final zza()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzro;->zzo:I

    return v0
.end method
