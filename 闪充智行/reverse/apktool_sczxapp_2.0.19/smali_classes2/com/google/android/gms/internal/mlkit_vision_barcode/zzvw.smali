.class public final enum Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;
.super Ljava/lang/Enum;
.source "com.google.android.gms:play-services-mlkit-barcode-scanning@@18.3.1"

# interfaces
.implements Lcom/google/android/gms/internal/mlkit_vision_barcode/zzfc;


# static fields
.field public static final enum zza:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzb:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzc:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzd:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zze:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzf:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzg:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzh:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzi:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzj:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzk:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzl:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzm:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzn:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzo:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field public static final enum zzp:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

.field private static final synthetic zzq:[Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;


# instance fields
.field private final zzr:I


# direct methods
.method static constructor <clinit>()V
    .locals 34

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    const-string v1, "UNRECOGNIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zza:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v1, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    .line 2
    const-string v3, "CODE_128"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzb:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v3, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    .line 3
    const-string v5, "CODE_39"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzc:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v5, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    .line 4
    const-string v7, "CODE_93"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzd:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v7, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    .line 5
    const-string v9, "CODABAR"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zze:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v9, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    .line 6
    const-string v11, "DATA_MATRIX"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzf:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v11, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    .line 7
    const-string v13, "EAN_13"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v14}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzg:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v13, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    .line 8
    const-string v15, "EAN_8"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2, v2}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzh:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v15, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    const/16 v17, 0x7

    .line 9
    const-string v2, "ITF"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4, v4}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v15, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzi:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v2, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    const/16 v19, 0x8

    .line 10
    const-string v4, "QR_CODE"

    const/16 v20, 0x2

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6, v6}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzj:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v4, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    const/16 v21, 0x9

    .line 11
    const-string v6, "UPC_A"

    const/16 v22, 0x3

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8, v8}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzk:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v6, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    const/16 v23, 0xa

    .line 12
    const-string v8, "UPC_E"

    const/16 v24, 0x4

    const/16 v10, 0xb

    invoke-direct {v6, v8, v10, v10}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzl:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v8, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    const/16 v25, 0xb

    .line 13
    const-string v10, "PDF417"

    const/16 v26, 0x5

    const/16 v12, 0xc

    invoke-direct {v8, v10, v12, v12}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzm:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v10, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    const/16 v27, 0xc

    .line 14
    const-string v12, "AZTEC"

    const/16 v28, 0x6

    const/16 v14, 0xd

    invoke-direct {v10, v12, v14, v14}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzn:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v12, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    const/16 v29, 0xd

    .line 15
    const-string v14, "DATABAR"

    move-object/from16 v30, v0

    const/16 v0, 0xe

    invoke-direct {v12, v14, v0, v0}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzo:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-instance v14, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    const/16 v31, 0xe

    .line 16
    const-string v0, "TEZ_CODE"

    move-object/from16 v32, v1

    const/16 v1, 0xf

    move-object/from16 v33, v2

    const/16 v2, 0x10

    invoke-direct {v14, v0, v1, v2}, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzp:Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    new-array v0, v2, [Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    aput-object v30, v0, v16

    aput-object v32, v0, v18

    aput-object v3, v0, v20

    aput-object v5, v0, v22

    aput-object v7, v0, v24

    aput-object v9, v0, v26

    aput-object v11, v0, v28

    aput-object v13, v0, v17

    aput-object v15, v0, v19

    aput-object v33, v0, v21

    aput-object v4, v0, v23

    aput-object v6, v0, v25

    aput-object v8, v0, v27

    aput-object v10, v0, v29

    aput-object v12, v0, v31

    aput-object v14, v0, v1

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzq:[Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzr:I

    return-void
.end method

.method public static values()[Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;
    .locals 1

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzq:[Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    invoke-virtual {v0}, [Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;

    return-object v0
.end method


# virtual methods
.method public final zza()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/mlkit_vision_barcode/zzvw;->zzr:I

    return v0
.end method
