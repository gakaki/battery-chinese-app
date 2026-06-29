.class public Lcom/werb/permissionschecker/PermissionChecker;
.super Ljava/lang/Object;
.source "PermissionChecker.java"


# static fields
.field public static final PERMISSION_REQUEST_CODE:I


# instance fields
.field private activity:Landroid/app/Activity;

.field private dialog:Lcom/werb/permissionschecker/PermissionDialog;

.field private permissions:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/werb/permissionschecker/PermissionChecker;->activity:Landroid/app/Activity;

    .line 23
    new-instance v0, Lcom/werb/permissionschecker/PermissionDialog;

    invoke-direct {v0, p1}, Lcom/werb/permissionschecker/PermissionDialog;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/werb/permissionschecker/PermissionChecker;->dialog:Lcom/werb/permissionschecker/PermissionDialog;

    return-void
.end method


# virtual methods
.method public hasAllPermissionsGranted([I)Z
    .locals 5

    .line 45
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget v3, p1, v2

    const/4 v4, -0x1

    if-ne v3, v4, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public isLackPermissions([Ljava/lang/String;)Z
    .locals 2

    .line 27
    iput-object p1, p0, Lcom/werb/permissionschecker/PermissionChecker;->permissions:[Ljava/lang/String;

    .line 28
    new-instance v0, Lcom/werb/permissionschecker/Checker;

    iget-object v1, p0, Lcom/werb/permissionschecker/PermissionChecker;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/werb/permissionschecker/Checker;-><init>(Landroid/content/Context;)V

    .line 29
    invoke-virtual {v0, p1}, Lcom/werb/permissionschecker/Checker;->lacksPermissions([Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public requestPermissions()V
    .locals 3

    .line 33
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionChecker;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/werb/permissionschecker/PermissionChecker;->permissions:[Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionChecker;->dialog:Lcom/werb/permissionschecker/PermissionDialog;

    invoke-virtual {v0, p1}, Lcom/werb/permissionschecker/PermissionDialog;->setMessage(Ljava/lang/String;)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionChecker;->dialog:Lcom/werb/permissionschecker/PermissionDialog;

    invoke-virtual {v0, p1}, Lcom/werb/permissionschecker/PermissionDialog;->setTitle(Ljava/lang/String;)V

    return-void
.end method

.method public showDialog()V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionChecker;->dialog:Lcom/werb/permissionschecker/PermissionDialog;

    invoke-virtual {v0}, Lcom/werb/permissionschecker/PermissionDialog;->init()V

    .line 55
    iget-object v0, p0, Lcom/werb/permissionschecker/PermissionChecker;->dialog:Lcom/werb/permissionschecker/PermissionDialog;

    invoke-virtual {v0}, Lcom/werb/permissionschecker/PermissionDialog;->show()V

    return-void
.end method
