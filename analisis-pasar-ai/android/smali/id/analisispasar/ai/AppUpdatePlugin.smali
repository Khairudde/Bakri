.class public Lid/analisispasar/ai/AppUpdatePlugin;
.super Lcom/getcapacitor/Plugin;
.source "AppUpdatePlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "AppUpdate"
.end annotation


# static fields
.field private static final APK_MIME:Ljava/lang/String; = "application/vnd.android.package-archive"

.field private static final FILE_PROVIDER:Ljava/lang/String; = "id.analisispasar.ai.fileprovider"

.field private static final LOCK:Ljava/lang/Object;


# instance fields
.field private volatile apkPath:Ljava/lang/String;

.field private volatile busy:Z

.field private volatile persen:I

.field private volatile pesan:Ljava/lang/String;

.field private volatile tahap:Ljava/lang/String;

.field private volatile terunduh:J

.field private volatile total:J


# direct methods
.method public static synthetic $r8$lambda$2K3Vxw9P9xeyttJnmM0sSG9AlEY(Lid/analisispasar/ai/AppUpdatePlugin;)V
    .registers 1

    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->bukaPengaturanIzin()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 28
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lid/analisispasar/ai/AppUpdatePlugin;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 25
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    .line 31
    const-string v0, "idle"

    iput-object v0, p0, Lid/analisispasar/ai/AppUpdatePlugin;->tahap:Ljava/lang/String;

    .line 35
    const-string v0, ""

    iput-object v0, p0, Lid/analisispasar/ai/AppUpdatePlugin;->pesan:Ljava/lang/String;

    .line 36
    iput-object v0, p0, Lid/analisispasar/ai/AppUpdatePlugin;->apkPath:Ljava/lang/String;

    return-void
.end method

.method private bolehPasang()Z
    .registers 3

    .line 284
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 286
    :cond_8
    :try_start_8
    invoke-virtual {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_14} :catch_15

    return v0

    .line 287
    :catch_15
    move-exception v0

    .line 288
    const/4 v0, 0x0

    return v0
.end method

.method private bukaKoneksi(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 191
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 192
    const/4 p1, 0x0

    move v1, p1

    :goto_7
    const/4 v2, 0x5

    if-ge v1, v2, :cond_80

    .line 193
    const-string v2, "https"

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_78

    .line 196
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 197
    invoke-virtual {v2, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 198
    const/16 v3, 0x4e20

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 199
    const/16 v3, 0x7530

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 200
    const-string v3, "Accept"

    const-string v4, "application/vnd.android.package-archive,application/octet-stream,*/*"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    const-string v3, "User-Agent"

    const-string v4, "AnalisisPasarAI-AppUpdate"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 203
    const/16 v4, 0x12d

    if-eq v3, v4, :cond_51

    const/16 v4, 0x12e

    if-eq v3, v4, :cond_51

    const/16 v4, 0x12f

    if-eq v3, v4, :cond_51

    const/16 v4, 0x133

    if-eq v3, v4, :cond_51

    const/16 v4, 0x134

    if-ne v3, v4, :cond_50

    goto :goto_51

    .line 216
    :cond_50
    return-object v2

    .line 208
    :cond_51
    :goto_51
    const-string v3, "Location"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 209
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 210
    if-eqz v3, :cond_70

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_70

    .line 213
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v0, v3}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 214
    nop

    .line 192
    add-int/lit8 v1, v1, 0x1

    move-object v0, v2

    goto :goto_7

    .line 211
    :cond_70
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Pengalihan unduhan tanpa tujuan."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 194
    :cond_78
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Pengalihan unduhan harus HTTPS."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 218
    :cond_80
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Terlalu banyak pengalihan unduhan."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private bukaPengaturanIzin()V
    .registers 5

    .line 293
    invoke-virtual {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    .line 295
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_31

    .line 296
    new-instance v1, Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 298
    invoke-virtual {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    goto :goto_38

    .line 301
    :cond_31
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.SECURITY_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 303
    :goto_38
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 304
    if-eqz v0, :cond_43

    .line 305
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_4a

    .line 307
    :cond_43
    invoke-virtual {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 309
    :goto_4a
    return-void
.end method

.method private emit()V
    .registers 3

    .line 334
    :try_start_0
    const-string v0, "progres"

    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->statusObject()Lcom/getcapacitor/JSObject;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lid/analisispasar/ai/AppUpdatePlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    .line 336
    goto :goto_b

    .line 335
    :catch_a
    move-exception v0

    .line 337
    :goto_b
    return-void
.end method

.method private jalankanUnduhDanPasang(Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V
    .registers 14

    .line 78
    const/4 v9, 0x0

    :try_start_1
    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->bolehPasang()Z

    move-result v0

    const/4 v10, 0x1

    if-nez v0, :cond_3e

    .line 79
    const-string v2, "izin"

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const-string v8, "Izinkan pemasangan dari aplikasi ini, lalu ketuk Update lagi."

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lid/analisispasar/ai/AppUpdatePlugin;->setStatus(Ljava/lang/String;IJJLjava/lang/String;)V

    .line 80
    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->emit()V

    .line 81
    invoke-virtual {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    .line 82
    if-eqz v0, :cond_27

    .line 83
    new-instance v1, Lid/analisispasar/ai/AppUpdatePlugin$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lid/analisispasar/ai/AppUpdatePlugin$$ExternalSyntheticLambda0;-><init>(Lid/analisispasar/ai/AppUpdatePlugin;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_2a

    .line 85
    :cond_27
    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->bukaPengaturanIzin()V

    .line 87
    :goto_2a
    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->statusObject()Lcom/getcapacitor/JSObject;

    move-result-object v0

    .line 88
    const-string v1, "perluIzin"

    invoke-virtual {v0, v1, v10}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 89
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_36} :catch_84
    .catchall {:try_start_1 .. :try_end_36} :catchall_82

    .line 117
    iput-boolean v9, p0, Lid/analisispasar/ai/AppUpdatePlugin;->busy:Z

    .line 118
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->setKeepAlive(Ljava/lang/Boolean;)V

    .line 90
    return-void

    .line 93
    :cond_3e
    :try_start_3e
    invoke-direct {p0, p2}, Lid/analisispasar/ai/AppUpdatePlugin;->unduhApk(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 94
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lid/analisispasar/ai/AppUpdatePlugin;->apkPath:Ljava/lang/String;

    .line 95
    const-string v2, "pasang"

    const/16 v3, 0x64

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    const-string v8, "Unduhan selesai. Konfirmasi pasang di Android."

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lid/analisispasar/ai/AppUpdatePlugin;->setStatus(Ljava/lang/String;IJJLjava/lang/String;)V

    .line 96
    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->emit()V

    .line 97
    invoke-direct {p0, v0}, Lid/analisispasar/ai/AppUpdatePlugin;->pasangApk(Ljava/io/File;)V

    .line 98
    const-string v2, "minta_buka_ulang"

    const/16 v3, 0x64

    .line 101
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 102
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    const-string v8, "Konfirmasi pasang di Android. Setelah selesai, buka ulang aplikasi."

    .line 98
    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lid/analisispasar/ai/AppUpdatePlugin;->setStatus(Ljava/lang/String;IJJLjava/lang/String;)V

    .line 105
    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->emit()V

    .line 106
    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->statusObject()Lcom/getcapacitor/JSObject;

    move-result-object v0

    .line 107
    const-string v1, "siapPasang"

    invoke-virtual {v0, v1, v10}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 108
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_81} :catch_84
    .catchall {:try_start_3e .. :try_end_81} :catchall_82

    goto :goto_b4

    .line 117
    :catchall_82
    move-exception v0

    goto :goto_bd

    .line 109
    :catch_84
    move-exception v0

    .line 110
    :try_start_85
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_9f

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9a

    goto :goto_9f

    .line 112
    :cond_9a
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_a1

    .line 111
    :cond_9f
    :goto_9f
    const-string v0, "Gagal mengunduh atau memasang pembaruan."

    .line 113
    :goto_a1
    const-string v2, "gagal"

    iget v3, p0, Lid/analisispasar/ai/AppUpdatePlugin;->persen:I

    iget-wide v4, p0, Lid/analisispasar/ai/AppUpdatePlugin;->terunduh:J

    iget-wide v6, p0, Lid/analisispasar/ai/AppUpdatePlugin;->total:J

    move-object v1, p0

    move-object v8, v0

    invoke-direct/range {v1 .. v8}, Lid/analisispasar/ai/AppUpdatePlugin;->setStatus(Ljava/lang/String;IJJLjava/lang/String;)V

    .line 114
    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->emit()V

    .line 115
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V
    :try_end_b4
    .catchall {:try_start_85 .. :try_end_b4} :catchall_82

    .line 117
    :goto_b4
    iput-boolean v9, p0, Lid/analisispasar/ai/AppUpdatePlugin;->busy:Z

    .line 118
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->setKeepAlive(Ljava/lang/Boolean;)V

    .line 119
    nop

    .line 120
    return-void

    .line 117
    :goto_bd
    iput-boolean v9, p0, Lid/analisispasar/ai/AppUpdatePlugin;->busy:Z

    .line 118
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->setKeepAlive(Ljava/lang/Boolean;)V

    .line 119
    throw v0
.end method

.method static synthetic lambda$pasangApk$1(Landroid/app/Activity;Landroid/content/Intent;[Ljava/lang/Exception;Ljava/lang/Object;)V
    .registers 4

    .line 263
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    .line 266
    goto :goto_8

    .line 264
    :catch_4
    move-exception p0

    .line 265
    const/4 p1, 0x0

    aput-object p0, p2, p1

    .line 267
    :goto_8
    monitor-enter p3

    .line 268
    :try_start_9
    invoke-virtual {p3}, Ljava/lang/Object;->notifyAll()V

    .line 269
    monitor-exit p3

    .line 270
    return-void

    .line 269
    :catchall_e
    move-exception p0

    monitor-exit p3
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_e

    throw p0
.end method

.method private pasangApk(Ljava/io/File;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 236
    invoke-virtual {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    .line 237
    if-eqz v0, :cond_8c

    .line 240
    invoke-virtual {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "id.analisispasar.ai.fileprovider"

    invoke-static {v1, v2, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 241
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 242
    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v1, p1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 243
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 244
    const/high16 v3, 0x10000000

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 246
    invoke-virtual {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 247
    const/high16 v4, 0x10000

    invoke-virtual {v3, v1, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    .line 248
    if-eqz v3, :cond_56

    .line 249
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_39
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_56

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 250
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v5, :cond_4a

    goto :goto_39

    .line 251
    :cond_4a
    invoke-virtual {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v4, p1, v2}, Landroid/content/Context;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    .line 256
    goto :goto_39

    .line 259
    :cond_56
    new-array p1, v2, [Ljava/lang/Exception;

    .line 260
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 261
    new-instance v3, Lid/analisispasar/ai/AppUpdatePlugin$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0, v1, p1, v2}, Lid/analisispasar/ai/AppUpdatePlugin$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Landroid/content/Intent;[Ljava/lang/Exception;Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 271
    monitor-enter v2

    .line 272
    const-wide/16 v0, 0x1f40

    :try_start_68
    invoke-virtual {v2, v0, v1}, Ljava/lang/Object;->wait(J)V

    .line 273
    monitor-exit v2
    :try_end_6c
    .catchall {:try_start_68 .. :try_end_6c} :catchall_89

    .line 274
    const/4 v0, 0x0

    aget-object v1, p1, v0

    if-eqz v1, :cond_88

    .line 275
    new-instance v1, Ljava/lang/Exception;

    .line 276
    aget-object v2, p1, v0

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_7e

    .line 277
    const-string p1, "Pemasang Android tidak bisa dibuka."

    goto :goto_84

    .line 278
    :cond_7e
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_84
    invoke-direct {v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 281
    :cond_88
    return-void

    .line 273
    :catchall_89
    move-exception p1

    :try_start_8a
    monitor-exit v2
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_89

    throw p1

    .line 238
    :cond_8c
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Aplikasi belum siap membuka pemasang."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private setStatus(Ljava/lang/String;IJJLjava/lang/String;)V
    .registers 8

    .line 312
    iput-object p1, p0, Lid/analisispasar/ai/AppUpdatePlugin;->tahap:Ljava/lang/String;

    .line 313
    iput p2, p0, Lid/analisispasar/ai/AppUpdatePlugin;->persen:I

    .line 314
    iput-wide p3, p0, Lid/analisispasar/ai/AppUpdatePlugin;->terunduh:J

    .line 315
    iput-wide p5, p0, Lid/analisispasar/ai/AppUpdatePlugin;->total:J

    .line 316
    if-nez p7, :cond_c

    const-string p7, ""

    :cond_c
    iput-object p7, p0, Lid/analisispasar/ai/AppUpdatePlugin;->pesan:Ljava/lang/String;

    .line 317
    return-void
.end method

.method private statusObject()Lcom/getcapacitor/JSObject;
    .registers 5

    .line 320
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 321
    const-string v1, "tahap"

    iget-object v2, p0, Lid/analisispasar/ai/AppUpdatePlugin;->tahap:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 322
    const-string v1, "persen"

    iget v2, p0, Lid/analisispasar/ai/AppUpdatePlugin;->persen:I

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 323
    const-string v1, "terunduh"

    iget-wide v2, p0, Lid/analisispasar/ai/AppUpdatePlugin;->terunduh:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;

    .line 324
    const-string v1, "total"

    iget-wide v2, p0, Lid/analisispasar/ai/AppUpdatePlugin;->total:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;

    .line 325
    const-string v1, "pesan"

    iget-object v2, p0, Lid/analisispasar/ai/AppUpdatePlugin;->pesan:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 326
    const-string v1, "sibuk"

    iget-boolean v2, p0, Lid/analisispasar/ai/AppUpdatePlugin;->busy:Z

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 327
    const-string v1, "bolehPasang"

    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->bolehPasang()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 328
    const-string v1, "apkPath"

    iget-object v2, p0, Lid/analisispasar/ai/AppUpdatePlugin;->apkPath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 329
    return-object v0
.end method

.method private tampakApk(Ljava/io/File;)Z
    .registers 6

    .line 222
    nop

    .line 224
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_8} :catch_2e
    .catchall {:try_start_3 .. :try_end_8} :catchall_25

    .line 225
    :try_start_8
    invoke-virtual {v2}, Ljava/io/FileInputStream;->read()I

    move-result p1

    .line 226
    invoke-virtual {v2}, Ljava/io/FileInputStream;->read()I

    move-result v1
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_10} :catch_22
    .catchall {:try_start_8 .. :try_end_10} :catchall_1f

    .line 227
    const/16 v3, 0x50

    if-ne p1, v3, :cond_19

    const/16 p1, 0x4b

    if-ne v1, p1, :cond_19

    const/4 v0, 0x1

    .line 231
    :cond_19
    :try_start_19
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_1c} :catch_1d

    goto :goto_1e

    :catch_1d
    move-exception p1

    .line 227
    :goto_1e
    return v0

    .line 231
    :catchall_1f
    move-exception p1

    move-object v1, v2

    goto :goto_26

    .line 228
    :catch_22
    move-exception p1

    move-object v1, v2

    goto :goto_2f

    .line 231
    :catchall_25
    move-exception p1

    :goto_26
    if-eqz v1, :cond_2d

    :try_start_28
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_2b} :catch_2c

    goto :goto_2d

    :catch_2c
    move-exception v0

    .line 232
    :cond_2d
    :goto_2d
    throw p1

    .line 228
    :catch_2e
    move-exception p1

    .line 229
    :goto_2f
    nop

    .line 231
    if-eqz v1, :cond_37

    :try_start_32
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_35} :catch_36

    goto :goto_37

    :catch_36
    move-exception p1

    .line 229
    :cond_37
    :goto_37
    return v0
.end method

.method private unduhApk(Ljava/lang/String;)Ljava/io/File;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 123
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lid/analisispasar/ai/AppUpdatePlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "updates"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 124
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_24

    .line 125
    :cond_1c
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Folder unduhan tidak bisa dibuat."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 127
    :cond_24
    :goto_24
    new-instance v1, Ljava/io/File;

    const-string v2, "analisis-pasar-ai-update.apk"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 128
    new-instance v2, Ljava/io/File;

    const-string v3, "analisis-pasar-ai-update.apk.part"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 129
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_3f

    goto :goto_47

    .line 130
    :cond_3f
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Sisa unduhan lama tidak bisa dihapus."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 133
    :cond_47
    :goto_47
    const-string v4, "unduh"

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-string v10, "Mengunduh pembaruan\u2026"

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v10}, Lid/analisispasar/ai/AppUpdatePlugin;->setStatus(Ljava/lang/String;IJJLjava/lang/String;)V

    .line 134
    invoke-direct/range {p0 .. p0}, Lid/analisispasar/ai/AppUpdatePlugin;->emit()V

    .line 136
    nop

    .line 137
    nop

    .line 138
    nop

    .line 140
    const/4 v3, 0x0

    :try_start_5c
    invoke-direct/range {p0 .. p1}, Lid/analisispasar/ai/AppUpdatePlugin;->bukaKoneksi(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v4
    :try_end_60
    .catchall {:try_start_5c .. :try_end_60} :catchall_1ea

    .line 141
    :try_start_60
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 142
    const/16 v5, 0xc8

    if-lt v0, v5, :cond_1bd

    const/16 v5, 0x12c

    if-ge v0, v5, :cond_1bd

    .line 145
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v5

    .line 146
    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-gez v0, :cond_77

    move-wide v5, v7

    .line 147
    :cond_77
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v14
    :try_end_7b
    .catchall {:try_start_60 .. :try_end_7b} :catchall_1e2

    .line 148
    :try_start_7b
    new-instance v15, Ljava/io/FileOutputStream;

    invoke-direct {v15, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_80
    .catchall {:try_start_7b .. :try_end_80} :catchall_1b5

    .line 149
    const/16 v0, 0x4000

    :try_start_82
    new-array v0, v0, [B

    .line 150
    nop

    .line 152
    const/4 v3, -0x1

    move v11, v3

    move-wide v9, v7

    .line 153
    :goto_88
    invoke-virtual {v14, v0}, Ljava/io/InputStream;->read([B)I

    move-result v12
    :try_end_8c
    .catchall {:try_start_82 .. :try_end_8c} :catchall_1a9

    if-eq v12, v3, :cond_127

    .line 154
    const/4 v13, 0x0

    :try_start_8f
    invoke-virtual {v15, v0, v13, v12}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_92
    .catchall {:try_start_8f .. :try_end_92} :catchall_11f

    .line 155
    move-object/from16 p1, v14

    int-to-long v13, v12

    add-long v12, v9, v13

    .line 156
    cmp-long v9, v5, v7

    if-lez v9, :cond_b8

    const-wide/16 v16, 0x64

    mul-long v16, v16, v12

    :try_start_9f
    div-long v7, v16, v5
    :try_end_a1
    .catchall {:try_start_9f .. :try_end_a1} :catchall_ad

    move-object/from16 v17, v4

    const-wide/16 v3, 0x63

    :try_start_a5
    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3
    :try_end_a9
    .catchall {:try_start_a5 .. :try_end_a9} :catchall_ab

    long-to-int v3, v3

    goto :goto_bb

    .line 168
    :catchall_ab
    move-exception v0

    goto :goto_b0

    :catchall_ad
    move-exception v0

    move-object/from16 v17, v4

    :goto_b0
    move-object/from16 v11, p0

    move-object/from16 v4, p1

    move-object v1, v0

    move-object v3, v15

    goto/16 :goto_1f1

    .line 156
    :cond_b8
    move-object/from16 v17, v4

    const/4 v3, 0x0

    .line 157
    :goto_bb
    if-ne v3, v11, :cond_c6

    if-gtz v9, :cond_c0

    goto :goto_c6

    :cond_c0
    move-object/from16 v4, p1

    move-wide v7, v12

    move-object/from16 v18, v15

    goto :goto_110

    .line 158
    :cond_c6
    :goto_c6
    nop

    .line 159
    const-string v4, "Mengunduh pembaruan\u2026 "

    if-lez v9, :cond_e5

    .line 160
    :try_start_cb
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "%"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_e2
    .catchall {:try_start_cb .. :try_end_e2} :catchall_ab

    move-object/from16 v16, v4

    goto :goto_fe

    .line 161
    :cond_e5
    :try_start_e5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " byte"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v16, v4

    .line 162
    :goto_fe
    const-string v10, "unduh"
    :try_end_100
    .catchall {:try_start_e5 .. :try_end_100} :catchall_11b

    move-object/from16 v9, p0

    move v11, v3

    move-wide v7, v12

    move-object/from16 v4, p1

    move-object/from16 v18, v15

    move-wide v14, v5

    :try_start_109
    invoke-direct/range {v9 .. v16}, Lid/analisispasar/ai/AppUpdatePlugin;->setStatus(Ljava/lang/String;IJJLjava/lang/String;)V

    .line 163
    invoke-direct/range {p0 .. p0}, Lid/analisispasar/ai/AppUpdatePlugin;->emit()V

    move v11, v3

    .line 165
    :goto_110
    move-object v14, v4

    move-wide v9, v7

    move-object/from16 v4, v17

    move-object/from16 v15, v18

    const/4 v3, -0x1

    const-wide/16 v7, 0x0

    goto/16 :goto_88

    .line 168
    :catchall_11b
    move-exception v0

    move-object/from16 v4, p1

    goto :goto_123

    :catchall_11f
    move-exception v0

    move-object/from16 v17, v4

    move-object v4, v14

    :goto_123
    move-object/from16 v18, v15

    goto/16 :goto_1a6

    .line 166
    :cond_127
    move-object/from16 v17, v4

    move-object v4, v14

    move-object/from16 v18, v15

    invoke-virtual/range {v18 .. v18}, Ljava/io/FileOutputStream;->flush()V
    :try_end_12f
    .catchall {:try_start_109 .. :try_end_12f} :catchall_1a5

    .line 168
    :try_start_12f
    invoke-virtual/range {v18 .. v18}, Ljava/io/FileOutputStream;->close()V
    :try_end_132
    .catch Ljava/lang/Exception; {:try_start_12f .. :try_end_132} :catch_133

    goto :goto_134

    :catch_133
    move-exception v0

    .line 169
    :goto_134
    if-eqz v4, :cond_13b

    :try_start_136
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_139
    .catch Ljava/lang/Exception; {:try_start_136 .. :try_end_139} :catch_13a

    goto :goto_13b

    :catch_13a
    move-exception v0

    .line 170
    :cond_13b
    :goto_13b
    if-eqz v17, :cond_140

    invoke-virtual/range {v17 .. v17}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 173
    :cond_140
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_19b

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x186a0

    cmp-long v0, v3, v5

    if-ltz v0, :cond_19b

    .line 176
    move-object/from16 v11, p0

    invoke-direct {v11, v2}, Lid/analisispasar/ai/AppUpdatePlugin;->tampakApk(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_193

    .line 179
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_16e

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_166

    goto :goto_16e

    .line 180
    :cond_166
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "APK lama tidak bisa diganti."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 182
    :cond_16e
    :goto_16e
    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_18b

    .line 185
    const-string v4, "unduh"

    const/16 v5, 0x64

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v8

    const-string v10, "Unduhan selesai."

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v10}, Lid/analisispasar/ai/AppUpdatePlugin;->setStatus(Ljava/lang/String;IJJLjava/lang/String;)V

    .line 186
    invoke-direct/range {p0 .. p0}, Lid/analisispasar/ai/AppUpdatePlugin;->emit()V

    .line 187
    return-object v1

    .line 183
    :cond_18b
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "APK unduhan tidak bisa disimpan."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 177
    :cond_193
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Berkas unduhan bukan APK."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 173
    :cond_19b
    move-object/from16 v11, p0

    .line 174
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Berkas unduhan terlalu kecil atau rusak."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 168
    :catchall_1a5
    move-exception v0

    :goto_1a6
    move-object/from16 v11, p0

    goto :goto_1b1

    :catchall_1a9
    move-exception v0

    move-object/from16 v11, p0

    move-object/from16 v17, v4

    move-object v4, v14

    move-object/from16 v18, v15

    :goto_1b1
    move-object v1, v0

    move-object/from16 v3, v18

    goto :goto_1f1

    :catchall_1b5
    move-exception v0

    move-object/from16 v11, p0

    move-object/from16 v17, v4

    move-object v4, v14

    move-object v1, v0

    goto :goto_1f1

    .line 142
    :cond_1bd
    move-object/from16 v11, p0

    move-object/from16 v17, v4

    .line 143
    :try_start_1c1
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unduhan gagal (HTTP "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1e0
    .catchall {:try_start_1c1 .. :try_end_1e0} :catchall_1e0

    .line 168
    :catchall_1e0
    move-exception v0

    goto :goto_1e7

    :catchall_1e2
    move-exception v0

    move-object/from16 v11, p0

    move-object/from16 v17, v4

    :goto_1e7
    move-object v1, v0

    move-object v4, v3

    goto :goto_1f1

    :catchall_1ea
    move-exception v0

    move-object/from16 v11, p0

    move-object v1, v0

    move-object v4, v3

    move-object/from16 v17, v4

    :goto_1f1
    if-eqz v3, :cond_1f8

    :try_start_1f3
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_1f6
    .catch Ljava/lang/Exception; {:try_start_1f3 .. :try_end_1f6} :catch_1f7

    goto :goto_1f8

    :catch_1f7
    move-exception v0

    .line 169
    :cond_1f8
    :goto_1f8
    if-eqz v4, :cond_1ff

    :try_start_1fa
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_1fd
    .catch Ljava/lang/Exception; {:try_start_1fa .. :try_end_1fd} :catch_1fe

    goto :goto_1ff

    :catch_1fe
    move-exception v0

    .line 170
    :cond_1ff
    :goto_1ff
    if-eqz v17, :cond_204

    invoke-virtual/range {v17 .. v17}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 171
    :cond_204
    throw v1
.end method


# virtual methods
.method public bukaIzinPasang(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 46
    :try_start_0
    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->bukaPengaturanIzin()V

    .line 47
    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->statusObject()Lcom/getcapacitor/JSObject;

    move-result-object v0

    .line 48
    const-string v1, "dibuka"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 49
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    .line 52
    goto :goto_22

    .line 50
    :catch_11
    move-exception v0

    .line 51
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1b

    const-string v0, "Pengaturan izin pasang tidak bisa dibuka."

    goto :goto_1f

    :cond_1b
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_1f
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 53
    :goto_22
    return-void
.end method

.method public getStatus(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 40
    invoke-direct {p0}, Lid/analisispasar/ai/AppUpdatePlugin;->statusObject()Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 41
    return-void
.end method

.method synthetic lambda$unduhDanPasang$0$id-analisispasar-ai-AppUpdatePlugin(Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V
    .registers 3

    .line 73
    invoke-direct {p0, p1, p2}, Lid/analisispasar/ai/AppUpdatePlugin;->jalankanUnduhDanPasang(Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    return-void
.end method

.method public unduhDanPasang(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 57
    const-string v0, "url"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 58
    if-nez v0, :cond_c

    const-string v0, ""

    .line 59
    :cond_c
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 60
    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1e

    .line 61
    const-string v0, "URL unduhan harus HTTPS."

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 62
    return-void

    .line 64
    :cond_1e
    sget-object v1, Lid/analisispasar/ai/AppUpdatePlugin;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 65
    :try_start_21
    iget-boolean v2, p0, Lid/analisispasar/ai/AppUpdatePlugin;->busy:Z

    if-eqz v2, :cond_2c

    .line 66
    const-string v0, "Pembaruan masih berjalan."

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 67
    monitor-exit v1

    return-void

    .line 69
    :cond_2c
    const/4 v2, 0x1

    iput-boolean v2, p0, Lid/analisispasar/ai/AppUpdatePlugin;->busy:Z

    .line 70
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_21 .. :try_end_30} :catchall_46

    .line 71
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->setKeepAlive(Ljava/lang/Boolean;)V

    .line 72
    nop

    .line 73
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lid/analisispasar/ai/AppUpdatePlugin$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, v0}, Lid/analisispasar/ai/AppUpdatePlugin$$ExternalSyntheticLambda1;-><init>(Lid/analisispasar/ai/AppUpdatePlugin;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    const-string p1, "app-update-download"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 74
    return-void

    .line 70
    :catchall_46
    move-exception p1

    :try_start_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw p1
.end method
