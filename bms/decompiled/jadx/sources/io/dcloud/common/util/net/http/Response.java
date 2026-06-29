package io.dcloud.common.util.net.http;

import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.IOUtil;
import io.dcloud.common.util.PdrUtil;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.Socket;

/* JADX INFO: loaded from: classes2.dex */
public class Response implements Runnable {
    AbsMgr mNetMgr;
    Socket mSocket;

    /* JADX INFO: renamed from: CR */
    private static final byte f5268CR = 13;

    /* JADX INFO: renamed from: LF */
    private static final byte f5269LF = 10;
    private static final byte[] CRLF = {f5268CR, f5269LF};
    String mUrl = null;
    final int BUFFER_SIZE = 10240;

    public Response(Socket socket, AbsMgr absMgr) {
        this.mSocket = socket;
        this.mNetMgr = absMgr;
        new Thread(this).start();
    }

    private void addResponseHead(long j, OutputStream outputStream) throws IOException {
        writeHeader(outputStream, "HTTP/1.1 200 OK");
        writeHeader(outputStream, "Content-Type: " + PdrUtil.getMimeType(this.mUrl));
        writeHeader(outputStream, "Access-Control-Allow-Origin: *");
        writeHeader(outputStream, "Access-Control-Allow-Headers: *");
        writeHeader(outputStream, "Content-Length: " + j);
        outputStream.write(CRLF);
        outputStream.flush();
    }

    private void write(OutputStream outputStream, String str) throws IOException {
        outputStream.write(str.getBytes());
    }

    private void writeRequest(OutputStream outputStream, String str) throws IOException {
        outputStream.write("GET /index.html HTTP/1.1".getBytes());
        byte[] bArr = CRLF;
        outputStream.write(bArr);
        outputStream.write(("Host: " + str).getBytes());
        outputStream.write(bArr);
        outputStream.write(bArr);
        outputStream.flush();
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        InputStream inputStream;
        InputStream inputStream2;
        Request request;
        String data;
        InputStream resInputStream;
        InputStream inputStream3;
        OutputStream outputStream = null;
        try {
            inputStream2 = this.mSocket.getInputStream();
            try {
                request = new Request(inputStream2);
                request.parse();
                data = request.getData();
            } catch (IOException e) {
                e = e;
                inputStream = null;
            } catch (Throwable th) {
                th = th;
                inputStream = null;
            }
        } catch (IOException e2) {
            e = e2;
            inputStream = null;
            inputStream2 = null;
        } catch (Throwable th2) {
            th = th2;
            inputStream = null;
            inputStream2 = null;
        }
        if (!data.startsWith(AbsoluteConst.SOCKET_NATIVE_COMMAND)) {
            if (data.startsWith(AbsoluteConst.SOCKET_CONNECTION)) {
                String strSubstring = data.substring(6);
                OutputStream outputStream2 = this.mSocket.getOutputStream();
                try {
                    String str = PdrUtil.isEquals(strSubstring, AbsoluteConst.SOCKET_CONN_REQUEST_ROOT_PATH) ? DeviceInfo.sDeviceRootDir : "";
                    Logger.m5245d("miniserver", strSubstring, str);
                    outputStream2.write(str.getBytes());
                    inputStream3 = null;
                    outputStream = outputStream2;
                } catch (IOException e3) {
                    e = e3;
                    outputStream = outputStream2;
                    inputStream = null;
                    try {
                        e.printStackTrace();
                        try {
                            IOUtil.close(inputStream2);
                            IOUtil.close(inputStream);
                            IOUtil.close(outputStream);
                            this.mSocket.close();
                            return;
                        } catch (Exception e4) {
                            e4.printStackTrace();
                            return;
                        }
                    } catch (Throwable th3) {
                        th = th3;
                    }
                } catch (Throwable th4) {
                    th = th4;
                    outputStream = outputStream2;
                    inputStream = null;
                }
            } else {
                String uri = request.getUri();
                this.mUrl = uri;
                if (uri == null) {
                    try {
                        IOUtil.close(inputStream2);
                        IOUtil.close((InputStream) null);
                        IOUtil.close((OutputStream) null);
                        this.mSocket.close();
                        return;
                    } catch (Exception e5) {
                        e5.printStackTrace();
                        return;
                    }
                }
                OutputStream outputStream3 = this.mSocket.getOutputStream();
                try {
                    byte[] bArr = new byte[10240];
                    if (this.mUrl.startsWith(AbsoluteConst.MINI_SERVER_BASE_RES)) {
                        resInputStream = PlatformUtil.getResInputStream("res/" + this.mUrl.substring(5));
                    } else {
                        resInputStream = (InputStream) this.mNetMgr.processEvent(IMgr.MgrType.AppMgr, 2, this.mUrl);
                    }
                    InputStream inputStream4 = resInputStream;
                    if (inputStream4 != null) {
                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                        while (true) {
                            int i = inputStream4.read(bArr);
                            if (i <= 0) {
                                break;
                            } else {
                                byteArrayOutputStream.write(bArr, 0, i);
                            }
                        }
                        byte[] byteArray = byteArrayOutputStream.toByteArray();
                        addResponseHead(byteArray.length, outputStream3);
                        outputStream3.write(byteArray);
                    } else {
                        Logger.m5251i("miniserver", "error url=" + this.mUrl);
                        outputStream3.write("HTTP/1.1 404 File Not Found\r\nContent-Type: text/html\r\nContent-Length: 23\r\n\r\n<h1>File Not Found</h1>".getBytes());
                    }
                    inputStream3 = inputStream4;
                    outputStream = outputStream3;
                } catch (IOException e6) {
                    e = e6;
                    inputStream = null;
                    outputStream = outputStream3;
                    e.printStackTrace();
                    IOUtil.close(inputStream2);
                    IOUtil.close(inputStream);
                    IOUtil.close(outputStream);
                    this.mSocket.close();
                    return;
                } catch (Throwable th5) {
                    th = th5;
                    inputStream = null;
                    outputStream = outputStream3;
                }
            }
            try {
                IOUtil.close(inputStream2);
                IOUtil.close(inputStream);
                IOUtil.close(outputStream);
                this.mSocket.close();
            } catch (Exception e7) {
                e7.printStackTrace();
            }
            throw th;
        }
        this.mNetMgr.processEvent(IMgr.MgrType.AppMgr, 7, data);
        inputStream3 = null;
        try {
            IOUtil.close(inputStream2);
            IOUtil.close(inputStream3);
            IOUtil.close(outputStream);
            this.mSocket.close();
        } catch (Exception e8) {
            e8.printStackTrace();
        }
    }

    void writeHeader(OutputStream outputStream, String str) throws IOException {
        write(outputStream, str);
        outputStream.write(CRLF);
    }
}
