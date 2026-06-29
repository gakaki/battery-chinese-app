package com.mtxny.ibms.util;

import com.mtxny.ibms.bluetooth.ByteHexUtil;
import com.mtxny.ibms.bluetooth.ChatClient;
import com.umeng.analytics.pro.bz;
import com.xiaomi.mipush.sdk.Constants;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.android.agoo.message.MessageService;

/* JADX INFO: loaded from: classes2.dex */
public class BlueBaseCommandUtil {
    private static BlueBaseCommandUtil util;
    private ChatClient client;

    private BlueBaseCommandUtil(ChatClient chatClient) {
        this.client = chatClient;
    }

    public static BlueBaseCommandUtil getInstance(ChatClient chatClient) {
        if (chatClient == null) {
            throw new RuntimeException("缺少连接的客户端");
        }
        BlueBaseCommandUtil blueBaseCommandUtil = new BlueBaseCommandUtil(chatClient);
        util = blueBaseCommandUtil;
        return blueBaseCommandUtil;
    }

    public static BlueBaseCommandUtil getInstance() {
        return util;
    }

    public void setListener(ChatClient.GetMase getMase) {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.setListener(getMase);
        }
    }

    public void settingread() {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send("settingread");
        }
    }

    public void stateread() {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send("stateread");
        }
    }

    public void settingset(String str) {
        if (this.client != null) {
            ParamSettingItemSet paramSettingItemSet = (ParamSettingItemSet) GsonUtil.GsonToBean(str, ParamSettingItemSet.class);
            paramSettingItemSet.setChargingprotectionVoltage(correcting(paramSettingItemSet.getChargingprotectionVoltage(), 2, "0001"));
            paramSettingItemSet.setDischargeprotectionVoltage(correcting(paramSettingItemSet.getDischargeprotectionVoltage(), 2, "0002"));
            paramSettingItemSet.setCargingRecoveryVoltage(correcting(paramSettingItemSet.getCargingRecoveryVoltage(), 2, "0005"));
            paramSettingItemSet.setDischargeRecoveryVoltage(correcting(paramSettingItemSet.getDischargeRecoveryVoltage(), 2, "0006"));
            paramSettingItemSet.setChargingSwitch(cal(switchChange(paramSettingItemSet.getChargingSwitch()), 1, "0011"));
            paramSettingItemSet.setDischargeSwitch(cal(switchChange(paramSettingItemSet.getDischargeSwitch()), 1, "0012"));
            paramSettingItemSet.setResidualCapacityAlarmValue(toHexCorrecting(paramSettingItemSet.getResidualCapacityAlarmValue(), 1, "0016"));
            paramSettingItemSet.setBatteryNumberSetting(toHexCorrecting(paramSettingItemSet.getBatteryNumberSetting(), 1, "0017"));
            paramSettingItemSet.setTemperatureProtectionValueOfProtectionPlate(correcting(paramSettingItemSet.getTemperatureProtectionValueOfProtectionPlate(), 2, "000C"));
            paramSettingItemSet.setBatteryTemperatureProtectionValue(correcting(paramSettingItemSet.getBatteryTemperatureProtectionValue(), 2, "000E"));
            paramSettingItemSet.setBatteryTemperatureRecoveryValue(correcting(paramSettingItemSet.getBatteryTemperatureRecoveryValue(), 2, "000F"));
            paramSettingItemSet.setTemperatureRecoveryValueOfProtectionPlate(correcting(paramSettingItemSet.getTemperatureRecoveryValueOfProtectionPlate(), 2, "0018"));
            paramSettingItemSet.setLowTemperatureProtectionValue(correcting(paramSettingItemSet.getLowTemperatureProtectionValue(), 2, "0019"));
            paramSettingItemSet.setLowTemperatureRecoveryValue(correcting(paramSettingItemSet.getLowTemperatureRecoveryValue(), 2, "0020"));
            String string = paramSettingItemSet.toString();
            this.client.send("settingset" + string);
        }
    }

    public void settingsetonekeyHard(String str) {
        if (this.client != null) {
            LogUtil.d("settingsetonekeyHard", "------------" + str);
            Map mapGsonToMaps = GsonUtil.GsonToMaps(str);
            String str2 = "";
            for (String str3 : mapGsonToMaps.keySet()) {
                int i = 0;
                try {
                    i = Integer.parseInt((String) mapGsonToMaps.get(str3), 10);
                } catch (Exception e) {
                    e.printStackTrace();
                }
                short s = (short) Integer.parseInt((String) mapGsonToMaps.get(str3));
                String str4 = s < 0 ? "" + Integer.toHexString(s).substring(4) : "" + StringUtil.numToHex16(i);
                if (str3.equals("chPtVolt")) {
                    str2 = str2 + "000102" + str4;
                } else if (str3.equals("dChPtVolt")) {
                    str2 = str2 + "000202" + str4;
                } else if (str3.equals("chReVolt")) {
                    str2 = str2 + "000502" + str4;
                } else if (str3.equals("dChReVolt")) {
                    str2 = str2 + "000602" + str4;
                } else if (str3.equals("chSwith")) {
                    str2 = str2 + "001101" + StringUtil.numToHex8(i);
                } else if (str3.equals("dChSwith")) {
                    str2 = str2 + "001201" + StringUtil.numToHex8(i);
                } else if (str3.equals("surSocWarn")) {
                    str2 = str2 + "001601" + StringUtil.numToHex8(i);
                } else if (str3.equals("batNum")) {
                    str2 = str2 + "001701" + StringUtil.numToHex8(i);
                } else if (str3.equals("mosOvTmp")) {
                    str2 = str2 + "000C02" + str4;
                } else if (str3.equals("batOvTmp")) {
                    str2 = str2 + "000E02" + str4;
                } else if (str3.equals("batReTmp")) {
                    str2 = str2 + "000F02" + str4;
                } else if (str3.equals("mosReTmp")) {
                    str2 = str2 + "001802" + str4;
                } else if (str3.equals("lowPtTmp")) {
                    str2 = str2 + "001902" + str4;
                } else if (str3.equals("lowReTmp")) {
                    str2 = str2 + "002002" + str4;
                }
            }
            this.client.send("settingset" + str2);
        }
    }

    public void settingsetonekeyExt(String str) {
        String str2 = (String) GsonUtil.GsonToMaps(str).get("blevalue");
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send("settingset" + str2);
        }
    }

    public void settingsetonekey(String str) {
        int i;
        if (this.client != null) {
            LogUtil.d("btlog_settingsetonekey", "------------" + str);
            Map mapGsonToMaps = GsonUtil.GsonToMaps(str);
            String str2 = "";
            for (String str3 : mapGsonToMaps.keySet()) {
                int i2 = 0;
                try {
                    i = Integer.parseInt((String) mapGsonToMaps.get(str3), 10);
                } catch (Exception e) {
                    e.printStackTrace();
                    i = 0;
                }
                if (str3.equals("batType")) {
                    str2 = str2 + "000101" + StringUtil.numToHex8(i);
                } else if (str3.equals("batNum")) {
                    str2 = str2 + "000201" + StringUtil.numToHex8(i);
                } else if (str3.equals("sChPtVolt")) {
                    str2 = str2 + "000302" + StringUtil.numToHex16(i);
                } else if (str3.equals("sChReVolt")) {
                    str2 = str2 + "000402" + StringUtil.numToHex16(i);
                } else if (str3.equals("sDchPtVolt")) {
                    str2 = str2 + "000502" + StringUtil.numToHex16(i);
                } else if (str3.equals("sDchReVolt")) {
                    str2 = str2 + "000602" + StringUtil.numToHex16(i);
                } else if (str3.equals("sDifVoltPt")) {
                    str2 = str2 + "000702" + StringUtil.numToHex16(i);
                } else if (str3.equals("chPtVolt")) {
                    str2 = str2 + "000802" + StringUtil.numToHex16(i);
                } else if (str3.equals("chReVolt")) {
                    str2 = str2 + "000902" + StringUtil.numToHex16(i);
                } else if (str3.equals("dChPtVolt")) {
                    str2 = str2 + "000A02" + StringUtil.numToHex16(i);
                } else if (str3.equals("dChReVolt")) {
                    str2 = str2 + "000B02" + StringUtil.numToHex16(i);
                } else if (str3.equals("secChPtVolt")) {
                    str2 = str2 + "000C02" + StringUtil.numToHex16(i);
                } else if (str3.equals("secDchPtVolt")) {
                    str2 = str2 + "000D02" + StringUtil.numToHex16(i);
                } else if (str3.equals("standCapSet")) {
                    str2 = str2 + "001104" + StringUtil.numToHex32(i);
                } else if (str3.equals("standCur")) {
                    str2 = str2 + "001202" + StringUtil.numToHex16(i);
                } else if (str3.equals("blanceSwith")) {
                    str2 = str2 + "001301" + StringUtil.numToHex8(i);
                } else if (str3.equals("blanceVolt")) {
                    str2 = str2 + "001402" + StringUtil.numToHex16(i);
                } else if (str3.equals("blanceCur")) {
                    str2 = str2 + "001502" + StringUtil.numToHex16(i);
                } else if (str3.equals("chSwith")) {
                    str2 = str2 + "001601" + StringUtil.numToHex8(i);
                } else if (str3.equals("dChSwith")) {
                    str2 = str2 + "001701" + StringUtil.numToHex8(i);
                } else if (str3.equals("surSocWarn")) {
                    str2 = str2 + "001801" + StringUtil.numToHex8(i);
                } else if (str3.equals("lowMode")) {
                    str2 = str2 + "001C01" + StringUtil.numToHex8(i);
                } else if (str3.equals("lowModeVa")) {
                    str2 = str2 + "001D01" + StringUtil.numToHex8(i);
                } else if (str3.equals("pdmosLoad")) {
                    str2 = str2 + "002001" + StringUtil.numToHex8(i);
                } else if (str3.equals("chPtArray")) {
                    String[] strArrSplit = ((String) mapGsonToMaps.get(str3)).split(Constants.ACCEPT_TIME_SEPARATOR_SP);
                    String str4 = "";
                    while (i2 < strArrSplit.length) {
                        str4 = str4 + StringUtil.numToHex16(Integer.parseInt(strArrSplit[i2]));
                        i2++;
                    }
                    str2 = str2 + "000E12" + str4;
                } else if (str3.equals("dChPtArray")) {
                    String[] strArrSplit2 = ((String) mapGsonToMaps.get(str3)).split(Constants.ACCEPT_TIME_SEPARATOR_SP);
                    String str5 = "";
                    while (i2 < strArrSplit2.length) {
                        str5 = str5 + StringUtil.numToHex16(Integer.parseInt(strArrSplit2[i2]));
                        i2++;
                    }
                    str2 = str2 + "000F12" + str5;
                } else if (str3.equals("tempArray")) {
                    String[] strArrSplit3 = ((String) mapGsonToMaps.get(str3)).split(Constants.ACCEPT_TIME_SEPARATOR_SP);
                    String str6 = "";
                    while (i2 < strArrSplit3.length) {
                        short s = (short) Integer.parseInt(strArrSplit3[i2]);
                        str6 = s < 0 ? str6 + Integer.toHexString(s).substring(4) : str6 + StringUtil.numToHex16(s);
                        i2++;
                    }
                    str2 = str2 + "001028" + str6;
                }
                LogUtil.d("btlog_settingsetonekey", "---key=" + str3 + "----comand=" + str2);
            }
            this.client.send("settingset" + str2);
        }
    }

    private String switchChange(String str) {
        return (StringUtil.isNotEmpty(str) && "2".equals(str)) ? MessageService.MSG_DB_READY_REPORT : str;
    }

    private String toHexCorrecting(String str, int i, String str2) {
        if (str == null) {
            return null;
        }
        boolean z = true;
        if (str.startsWith(Constants.ACCEPT_TIME_SEPARATOR_SERVER)) {
            str = str.substring(1);
        } else {
            z = false;
        }
        String binaryString = Integer.toBinaryString(Integer.parseInt(str));
        int i2 = i * 8;
        if (binaryString.length() < i2) {
            int length = i2 - binaryString.length();
            for (int i3 = 0; i3 < length; i3++) {
                if (i3 != length - 1) {
                    binaryString = MessageService.MSG_DB_READY_REPORT + binaryString;
                } else if (z) {
                    binaryString = "1" + binaryString;
                } else {
                    binaryString = MessageService.MSG_DB_READY_REPORT + binaryString;
                }
            }
        } else if (binaryString.length() > i2) {
            ToastUtil.showMsg("蓝牙设置参数不合法");
        }
        return cal(Integer.toHexString(Integer.parseInt(binaryString, 2)), i, str2);
    }

    private String correcting(String str, int i, String str2) {
        if (str == null) {
            return null;
        }
        boolean z = true;
        if (str.startsWith(Constants.ACCEPT_TIME_SEPARATOR_SERVER)) {
            str = str.substring(1);
        } else {
            z = false;
        }
        String binaryString = Integer.toBinaryString((int) (Float.parseFloat(str) * 100.0f));
        int i2 = i * 8;
        if (binaryString.length() < i2) {
            int length = i2 - binaryString.length();
            for (int i3 = 0; i3 < length; i3++) {
                if (i3 != length - 1) {
                    binaryString = MessageService.MSG_DB_READY_REPORT + binaryString;
                } else if (z) {
                    binaryString = "1" + binaryString;
                } else {
                    binaryString = MessageService.MSG_DB_READY_REPORT + binaryString;
                }
            }
        } else if (binaryString.length() > i2) {
            ToastUtil.showMsg("蓝牙设置参数不合法");
        }
        return cal(Integer.toHexString(Integer.parseInt(binaryString, 2)), i, str2);
    }

    private static String cal(String str, int i, String str2) {
        if (str == null) {
            return null;
        }
        int i2 = i * 2;
        if (str.length() < i2) {
            int length = i2 - str.length();
            for (int i3 = 0; i3 < length; i3++) {
                str = MessageService.MSG_DB_READY_REPORT + str;
            }
        } else if (str.length() > i2) {
            ToastUtil.showMsg("蓝牙设置参数不合法");
        }
        return str2 + MessageService.MSG_DB_READY_REPORT + i + str;
    }

    public class ParamSettingItemSet {
        private String batteryNumberSetting;
        private String batteryTemperatureProtectionValue;
        private String batteryTemperatureRecoveryValue;
        private String cargingRecoveryVoltage;
        private String chargingSwitch;
        private String chargingprotectionVoltage;
        private String dischargeRecoveryVoltage;
        private String dischargeSwitch;
        private String dischargeprotectionVoltage;
        private String lowTemperatureProtectionValue;
        private String lowTemperatureRecoveryValue;
        private String residualCapacityAlarmValue;
        private String temperatureProtectionValueOfProtectionPlate;
        private String temperatureRecoveryValueOfProtectionPlate;

        private String nullToEmpty(String str) {
            return str == null ? "" : str;
        }

        public ParamSettingItemSet() {
        }

        public String getChargingprotectionVoltage() {
            return this.chargingprotectionVoltage;
        }

        public void setChargingprotectionVoltage(String str) {
            this.chargingprotectionVoltage = str;
        }

        public String getDischargeprotectionVoltage() {
            return this.dischargeprotectionVoltage;
        }

        public void setDischargeprotectionVoltage(String str) {
            this.dischargeprotectionVoltage = str;
        }

        public String getCargingRecoveryVoltage() {
            return this.cargingRecoveryVoltage;
        }

        public void setCargingRecoveryVoltage(String str) {
            this.cargingRecoveryVoltage = str;
        }

        public String getDischargeRecoveryVoltage() {
            return this.dischargeRecoveryVoltage;
        }

        public void setDischargeRecoveryVoltage(String str) {
            this.dischargeRecoveryVoltage = str;
        }

        public String getTemperatureProtectionValueOfProtectionPlate() {
            return this.temperatureProtectionValueOfProtectionPlate;
        }

        public void setTemperatureProtectionValueOfProtectionPlate(String str) {
            this.temperatureProtectionValueOfProtectionPlate = str;
        }

        public String getBatteryTemperatureProtectionValue() {
            return this.batteryTemperatureProtectionValue;
        }

        public void setBatteryTemperatureProtectionValue(String str) {
            this.batteryTemperatureProtectionValue = str;
        }

        public String getBatteryTemperatureRecoveryValue() {
            return this.batteryTemperatureRecoveryValue;
        }

        public void setBatteryTemperatureRecoveryValue(String str) {
            this.batteryTemperatureRecoveryValue = str;
        }

        public String getChargingSwitch() {
            return this.chargingSwitch;
        }

        public void setChargingSwitch(String str) {
            this.chargingSwitch = str;
        }

        public String getDischargeSwitch() {
            return this.dischargeSwitch;
        }

        public void setDischargeSwitch(String str) {
            this.dischargeSwitch = str;
        }

        public String getResidualCapacityAlarmValue() {
            return this.residualCapacityAlarmValue;
        }

        public void setResidualCapacityAlarmValue(String str) {
            this.residualCapacityAlarmValue = str;
        }

        public String getBatteryNumberSetting() {
            return this.batteryNumberSetting;
        }

        public void setBatteryNumberSetting(String str) {
            this.batteryNumberSetting = str;
        }

        public String getTemperatureRecoveryValueOfProtectionPlate() {
            return this.temperatureRecoveryValueOfProtectionPlate;
        }

        public void setTemperatureRecoveryValueOfProtectionPlate(String str) {
            this.temperatureRecoveryValueOfProtectionPlate = str;
        }

        public String getLowTemperatureProtectionValue() {
            return this.lowTemperatureProtectionValue;
        }

        public void setLowTemperatureProtectionValue(String str) {
            this.lowTemperatureProtectionValue = str;
        }

        public String getLowTemperatureRecoveryValue() {
            return this.lowTemperatureRecoveryValue;
        }

        public void setLowTemperatureRecoveryValue(String str) {
            this.lowTemperatureRecoveryValue = str;
        }

        public String toString() {
            return nullToEmpty(this.chargingprotectionVoltage) + nullToEmpty(this.dischargeprotectionVoltage) + nullToEmpty(this.cargingRecoveryVoltage) + nullToEmpty(this.dischargeRecoveryVoltage) + nullToEmpty(this.temperatureProtectionValueOfProtectionPlate) + nullToEmpty(this.batteryTemperatureProtectionValue) + nullToEmpty(this.batteryTemperatureRecoveryValue) + nullToEmpty(this.chargingSwitch) + nullToEmpty(this.dischargeSwitch) + nullToEmpty(this.residualCapacityAlarmValue) + nullToEmpty(this.batteryNumberSetting) + nullToEmpty(this.temperatureRecoveryValueOfProtectionPlate) + nullToEmpty(this.lowTemperatureProtectionValue) + nullToEmpty(this.lowTemperatureRecoveryValue);
        }
    }

    public void restart() {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send("restart");
        }
    }

    public void reset() {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send("reset");
        }
    }

    public void forceDis() {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send("FORCEDIS");
        }
    }

    public void forceHeat() {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send("FORCEHEAT");
        }
    }

    public void locate() {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send("locate");
        }
    }

    public void mreboot() {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send("mreboot");
        }
    }

    public void shutdownSleep() {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send("textcmd###MDESETMCUCMD###[BMS|ENTRY|SLEEP,ON]#");
        }
    }

    public void init() {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send("MTKSPPForMMI");
        }
    }

    public void sendMsg(String str) {
        ChatClient chatClient = this.client;
        if (chatClient != null) {
            chatClient.send(str);
        }
    }

    private static ItemCommand getCommandItem(int i, String str, String str2) throws Exception {
        String strSubstring = str.substring(i);
        String strSubstring2 = strSubstring.substring(0, 4);
        String strSubstring3 = strSubstring.substring(4, 6);
        String strSubstring4 = strSubstring.substring(6, (Integer.parseInt(strSubstring3, 16) * 2) + 6);
        ItemCommand itemCommand = new ItemCommand();
        itemCommand.setCommand(strSubstring2);
        itemCommand.setLength(strSubstring3);
        itemCommand.setContent(strSubstring4);
        return parseItem(itemCommand, str2);
    }

    private static List<ItemCommand> getCommand(int i, String str, List<ItemCommand> list, String str2) throws Exception {
        list.add(getCommandItem(i, str, str2));
        int totalLength = 0;
        for (int i2 = 0; i2 < list.size(); i2++) {
            totalLength += list.get(i2).getTotalLength();
        }
        return totalLength < str.length() ? getCommand(totalLength, str, list, str2) : list;
    }

    public static class BaseResp {
        private String commandId;
        private String commandNameId;
        List<ItemCommand> commands;

        public List<ItemCommand> getCommands() {
            return this.commands;
        }

        public void setCommands(List<ItemCommand> list) {
            this.commands = list;
        }

        public String getCommandId() {
            return this.commandId;
        }

        public void setCommandId(String str) {
            this.commandId = str;
        }

        public void setCommandNameId(String str) {
            this.commandNameId = str;
        }

        public String getCommandNameId() {
            return this.commandNameId;
        }
    }

    public static class ItemCommand {
        private String command;
        private String content;
        private String contentDesc;
        private String length;
        private String name;

        public String getName() {
            return this.name;
        }

        public void setName(String str) {
            this.name = str;
        }

        public String getContentDesc() {
            return this.contentDesc;
        }

        public void setContentDesc(String str) {
            this.contentDesc = str;
        }

        public int getTotalLength() {
            return this.command.length() + this.length.length() + this.content.length();
        }

        public String getCommand() {
            return this.command;
        }

        public void setCommand(String str) {
            this.command = str;
        }

        public String getLength() {
            return this.length;
        }

        public void setLength(String str) {
            this.length = str;
        }

        public String getContent() {
            return this.content;
        }

        public void setContent(String str) {
            this.content = str;
        }
    }

    public static BaseResp parseStr(String str) {
        BaseResp baseResp = new BaseResp();
        baseResp.setCommandId(str.substring(0, 2));
        LogUtil.d("parseStr", "command===" + str);
        if (baseResp.getCommandId().toUpperCase().equals("D1") || baseResp.getCommandId().toUpperCase().equals("E1")) {
            baseResp.setCommandNameId("状态数据");
        } else if (baseResp.getCommandId().toUpperCase().equals("D2") || baseResp.getCommandId().toUpperCase().equals("E2")) {
            baseResp.setCommandNameId("设置数据");
        }
        try {
            baseResp.setCommands(getCommand(0, str.substring(2), new ArrayList(), baseResp.getCommandId()));
            return baseResp;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static ItemCommand getItem(BaseResp baseResp, String str) {
        for (int i = 0; i < baseResp.getCommands().size(); i++) {
            ItemCommand itemCommand = baseResp.getCommands().get(i);
            if (itemCommand.getCommand().equals(str)) {
                return itemCommand;
            }
        }
        return null;
    }

    public static ItemCommand parseItem(ItemCommand itemCommand, String str) {
        if (str.toLowerCase().equals("d1")) {
            parseStatus(itemCommand);
        } else if (str.toLowerCase().equals("d2")) {
            parseSetting(itemCommand);
        } else if (str.toLowerCase().equals("e1")) {
            parseSoftStatus(itemCommand);
        } else if (str.toLowerCase().equals("e2")) {
            parseSoftSetting(itemCommand);
        }
        return itemCommand;
    }

    private static List<String> strToList(String str, int i) {
        ArrayList arrayList = new ArrayList();
        int i2 = 0;
        while (i2 < str.length()) {
            int i3 = i2 + i;
            arrayList.add(str.substring(i2, i3));
            i2 = i3;
        }
        return arrayList;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static void parseSoftStatus(ItemCommand itemCommand) {
        int i;
        String content = itemCommand.getContent();
        String upperCase = itemCommand.getCommand().toUpperCase();
        try {
            i = Integer.parseInt(content, 16);
        } catch (Exception e) {
            e.printStackTrace();
            i = 0;
        }
        byte b = -1;
        int iHashCode = upperCase.hashCode();
        switch (iHashCode) {
            case 1477633:
                if (upperCase.equals("0001")) {
                    b = 4;
                }
                break;
            case 1477634:
                if (upperCase.equals("0002")) {
                    b = 5;
                }
                break;
            case 1477635:
                if (upperCase.equals("0003")) {
                    b = 6;
                }
                break;
            case 1477636:
                if (upperCase.equals("0004")) {
                    b = 24;
                }
                break;
            case 1477637:
                if (upperCase.equals("0005")) {
                    b = 25;
                }
                break;
            case 1477638:
                if (upperCase.equals("0006")) {
                    b = 26;
                }
                break;
            case 1477639:
                if (upperCase.equals("0007")) {
                    b = 27;
                }
                break;
            case 1477640:
                if (upperCase.equals("0008")) {
                    b = 28;
                }
                break;
            case 1477641:
                if (upperCase.equals("0009")) {
                    b = 29;
                }
                break;
            default:
                switch (iHashCode) {
                    case 1477649:
                        if (upperCase.equals("000A")) {
                            b = 30;
                        }
                        break;
                    case 1477650:
                        if (upperCase.equals("000B")) {
                            b = 31;
                        }
                        break;
                    case 1477651:
                        if (upperCase.equals("000C")) {
                            b = 32;
                        }
                        break;
                    case 1477652:
                        if (upperCase.equals("000D")) {
                            b = 33;
                        }
                        break;
                    case 1477653:
                        if (upperCase.equals("000E")) {
                            b = 34;
                        }
                        break;
                    case 1477654:
                        if (upperCase.equals("000F")) {
                            b = 35;
                        }
                        break;
                    default:
                        switch (iHashCode) {
                            case 1477663:
                                if (upperCase.equals("0010")) {
                                    b = 36;
                                }
                                break;
                            case 1477664:
                                if (upperCase.equals("0011")) {
                                    b = 37;
                                }
                                break;
                            case 1477665:
                                if (upperCase.equals("0012")) {
                                    b = 38;
                                }
                                break;
                            case 1477666:
                                if (upperCase.equals("0013")) {
                                    b = 39;
                                }
                                break;
                            case 1477667:
                                if (upperCase.equals("0014")) {
                                    b = 40;
                                }
                                break;
                            case 1477668:
                                if (upperCase.equals("0015")) {
                                    b = 41;
                                }
                                break;
                            case 1477669:
                                if (upperCase.equals("0016")) {
                                    b = 42;
                                }
                                break;
                            case 1477670:
                                if (upperCase.equals("0017")) {
                                    b = 43;
                                }
                                break;
                            case 1477671:
                                if (upperCase.equals("0018")) {
                                    b = 44;
                                }
                                break;
                            case 1477672:
                                if (upperCase.equals("0019")) {
                                    b = 58;
                                }
                                break;
                            default:
                                switch (iHashCode) {
                                    case 1477680:
                                        if (upperCase.equals("001A")) {
                                            b = 45;
                                        }
                                        break;
                                    case 1477681:
                                        if (upperCase.equals("001B")) {
                                            b = 53;
                                        }
                                        break;
                                    case 1477682:
                                        if (upperCase.equals("001C")) {
                                            b = 54;
                                        }
                                        break;
                                    case 1477683:
                                        if (upperCase.equals("001D")) {
                                            b = 55;
                                        }
                                        break;
                                    case 1477684:
                                        if (upperCase.equals("001E")) {
                                            b = 56;
                                        }
                                        break;
                                    case 1477685:
                                        if (upperCase.equals("001F")) {
                                            b = 57;
                                        }
                                        break;
                                    default:
                                        switch (iHashCode) {
                                            case 1477694:
                                                if (upperCase.equals("0020")) {
                                                    b = 46;
                                                }
                                                break;
                                            case 1477695:
                                                if (upperCase.equals("0021")) {
                                                    b = 47;
                                                }
                                                break;
                                            case 1477696:
                                                if (upperCase.equals("0022")) {
                                                    b = 48;
                                                }
                                                break;
                                            case 1477697:
                                                if (upperCase.equals("0023")) {
                                                    b = 49;
                                                }
                                                break;
                                            case 1477698:
                                                if (upperCase.equals("0024")) {
                                                    b = 50;
                                                }
                                                break;
                                            case 1477699:
                                                if (upperCase.equals("0025")) {
                                                    b = 51;
                                                }
                                                break;
                                            case 1477700:
                                                if (upperCase.equals("0026")) {
                                                    b = 52;
                                                }
                                                break;
                                            case 1477701:
                                                if (upperCase.equals("0027")) {
                                                    b = 18;
                                                }
                                                break;
                                            case 1477702:
                                                if (upperCase.equals("0028")) {
                                                    b = 19;
                                                }
                                                break;
                                            default:
                                                switch (iHashCode) {
                                                    case 1477726:
                                                        if (upperCase.equals("0031")) {
                                                            b = 12;
                                                        }
                                                        break;
                                                    case 1477727:
                                                        if (upperCase.equals("0032")) {
                                                            b = bz.k;
                                                        }
                                                        break;
                                                    case 1477728:
                                                        if (upperCase.equals("0033")) {
                                                            b = 1;
                                                        }
                                                        break;
                                                    case 1477729:
                                                        if (upperCase.equals("0034")) {
                                                            b = 2;
                                                        }
                                                        break;
                                                    case 1477730:
                                                        if (upperCase.equals("0035")) {
                                                            b = 3;
                                                        }
                                                        break;
                                                    case 1477731:
                                                        if (upperCase.equals("0036")) {
                                                            b = 20;
                                                        }
                                                        break;
                                                    case 1477732:
                                                        if (upperCase.equals("0037")) {
                                                            b = bz.l;
                                                        }
                                                        break;
                                                    case 1477733:
                                                        if (upperCase.equals("0038")) {
                                                            b = bz.m;
                                                        }
                                                        break;
                                                    case 1477734:
                                                        if (upperCase.equals("0039")) {
                                                            b = bz.n;
                                                        }
                                                        break;
                                                    default:
                                                        switch (iHashCode) {
                                                            case 1477742:
                                                                if (upperCase.equals("003A")) {
                                                                    b = 17;
                                                                }
                                                                break;
                                                            case 1478176:
                                                                if (upperCase.equals("00AA")) {
                                                                    b = 22;
                                                                }
                                                                break;
                                                            case 1478181:
                                                                if (upperCase.equals("00AF")) {
                                                                    b = 23;
                                                                }
                                                                break;
                                                            case 1508384:
                                                                if (upperCase.equals("1100")) {
                                                                    b = 0;
                                                                }
                                                                break;
                                                            default:
                                                                switch (iHashCode) {
                                                                    case 1477818:
                                                                        if (upperCase.equals("0060")) {
                                                                            b = 7;
                                                                        }
                                                                        break;
                                                                    case 1477819:
                                                                        if (upperCase.equals("0061")) {
                                                                            b = 21;
                                                                        }
                                                                        break;
                                                                    case 1477820:
                                                                        if (upperCase.equals("0062")) {
                                                                            b = 9;
                                                                        }
                                                                        break;
                                                                    case 1477821:
                                                                        if (upperCase.equals("0063")) {
                                                                            b = 8;
                                                                        }
                                                                        break;
                                                                    case 1477822:
                                                                        if (upperCase.equals("0064")) {
                                                                            b = 10;
                                                                        }
                                                                        break;
                                                                    case 1477823:
                                                                        if (upperCase.equals("0065")) {
                                                                            b = 11;
                                                                        }
                                                                        break;
                                                                }
                                                                break;
                                                        }
                                                        break;
                                                }
                                                break;
                                        }
                                        break;
                                }
                                break;
                        }
                        break;
                }
                break;
        }
        switch (b) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
                itemCommand.setContentDesc(i + "");
                break;
            case 12:
            case 13:
            case 14:
            case 15:
            case 16:
            case 17:
            case 18:
            case 19:
                byte[] bArrHexToByteArray = ByteHexUtil.hexToByteArray(content);
                StringBuilder sb = new StringBuilder();
                for (byte b2 : bArrHexToByteArray) {
                    if (b2 != 0 || !upperCase.equals("0031")) {
                        sb.append((char) b2);
                    } else if (!content.equals("0000000000000000000000000000000000000000") && upperCase.equals("0032")) {
                        itemCommand.setContentDesc(MessageService.MSG_DB_READY_REPORT);
                    } else {
                        itemCommand.setContentDesc(sb.toString());
                    }
                    break;
                }
                if (!content.equals("0000000000000000000000000000000000000000")) {
                }
                itemCommand.setContentDesc(sb.toString());
                break;
            case 20:
            case 21:
                byte[] bArrHexStringToByte = StringUtil.hexStringToByte(content);
                String strSubstring = "";
                for (int i2 = 0; i2 < content.length() / 2; i2++) {
                    strSubstring = strSubstring + ((int) bArrHexStringToByte[i2]) + Constants.ACCEPT_TIME_SEPARATOR_SP;
                }
                if (strSubstring != "") {
                    strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
                }
                itemCommand.setContentDesc(strSubstring);
                break;
            case 22:
                itemCommand.setContentDesc(i + "");
                break;
            case 23:
                LogUtil.e("bttest", "------00AF===" + i);
                itemCommand.setContentDesc(i + "");
                break;
            case 24:
                List<String> strList = StringUtil.getStrList(content, 4, content.length() / 4);
                String strSubstring2 = "";
                for (int i3 = 0; i3 < strList.size(); i3++) {
                    strSubstring2 = strSubstring2 + strList.get(i3) + Constants.ACCEPT_TIME_SEPARATOR_SP;
                }
                if (strSubstring2 != "") {
                    strSubstring2 = strSubstring2.substring(0, strSubstring2.length() - 1);
                }
                itemCommand.setContentDesc(strSubstring2);
                break;
            case 25:
            case 26:
            case 27:
            case 28:
            case 29:
            case 30:
            case 31:
            case 32:
            case 33:
            case 34:
            case 35:
            case 36:
            case 37:
            case 38:
            case 39:
            case 40:
            case 41:
            case 42:
            case 43:
            case 44:
            case 45:
            case 46:
            case 47:
            case 48:
            case 49:
            case 50:
            case 51:
            case 52:
                itemCommand.setContentDesc(content + "");
                break;
            case 53:
            case 54:
            case 55:
            case 56:
            case 57:
                short s = (short) Integer.parseInt(content, 16);
                if (s != -27300) {
                    itemCommand.setContentDesc(new BigDecimal(((int) s) + "").multiply(new BigDecimal("0.01")).floatValue() + "");
                } else {
                    itemCommand.setContentDesc(((int) ((short) (s / 100))) + "");
                }
                break;
            case 58:
                String fullBinaryString = StringUtil.toFullBinaryString(i);
                List<String> strList2 = StringUtil.getStrList(fullBinaryString, 1, fullBinaryString.length());
                String strSubstring3 = "";
                for (int i4 = 0; i4 < strList2.size(); i4++) {
                    strSubstring3 = strSubstring3 + strList2.get(i4) + Constants.ACCEPT_TIME_SEPARATOR_SP;
                }
                if (strSubstring3 != "") {
                    strSubstring3 = strSubstring3.substring(0, strSubstring3.length() - 1);
                }
                itemCommand.setContentDesc(strSubstring3);
                break;
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static void parseSoftSetting(ItemCommand itemCommand) {
        int i;
        String content = itemCommand.getContent();
        String upperCase = itemCommand.getCommand().toUpperCase();
        try {
            i = Integer.parseInt(content, 16);
        } catch (Exception e) {
            e.printStackTrace();
            i = 0;
        }
        byte b = -1;
        int iHashCode = upperCase.hashCode();
        if (iHashCode != 1477694) {
            if (iHashCode != 1508384) {
                switch (iHashCode) {
                    case 1477633:
                        if (upperCase.equals("0001")) {
                            b = 1;
                        }
                        break;
                    case 1477634:
                        if (upperCase.equals("0002")) {
                            b = 2;
                        }
                        break;
                    case 1477635:
                        if (upperCase.equals("0003")) {
                            b = 7;
                        }
                        break;
                    case 1477636:
                        if (upperCase.equals("0004")) {
                            b = 8;
                        }
                        break;
                    case 1477637:
                        if (upperCase.equals("0005")) {
                            b = 9;
                        }
                        break;
                    case 1477638:
                        if (upperCase.equals("0006")) {
                            b = 10;
                        }
                        break;
                    case 1477639:
                        if (upperCase.equals("0007")) {
                            b = 11;
                        }
                        break;
                    case 1477640:
                        if (upperCase.equals("0008")) {
                            b = 12;
                        }
                        break;
                    case 1477641:
                        if (upperCase.equals("0009")) {
                            b = bz.k;
                        }
                        break;
                    default:
                        switch (iHashCode) {
                            case 1477649:
                                if (upperCase.equals("000A")) {
                                    b = bz.l;
                                }
                                break;
                            case 1477650:
                                if (upperCase.equals("000B")) {
                                    b = bz.m;
                                }
                                break;
                            case 1477651:
                                if (upperCase.equals("000C")) {
                                    b = bz.n;
                                }
                                break;
                            case 1477652:
                                if (upperCase.equals("000D")) {
                                    b = 17;
                                }
                                break;
                            case 1477653:
                                if (upperCase.equals("000E")) {
                                    b = 25;
                                }
                                break;
                            case 1477654:
                                if (upperCase.equals("000F")) {
                                    b = 26;
                                }
                                break;
                            default:
                                switch (iHashCode) {
                                    case 1477663:
                                        if (upperCase.equals("0010")) {
                                            b = 27;
                                        }
                                        break;
                                    case 1477664:
                                        if (upperCase.equals("0011")) {
                                            b = 18;
                                        }
                                        break;
                                    case 1477665:
                                        if (upperCase.equals("0012")) {
                                            b = 19;
                                        }
                                        break;
                                    case 1477666:
                                        if (upperCase.equals("0013")) {
                                            b = 3;
                                        }
                                        break;
                                    case 1477667:
                                        if (upperCase.equals("0014")) {
                                            b = 20;
                                        }
                                        break;
                                    case 1477668:
                                        if (upperCase.equals("0015")) {
                                            b = 21;
                                        }
                                        break;
                                    case 1477669:
                                        if (upperCase.equals("0016")) {
                                            b = 4;
                                        }
                                        break;
                                    case 1477670:
                                        if (upperCase.equals("0017")) {
                                            b = 5;
                                        }
                                        break;
                                    case 1477671:
                                        if (upperCase.equals("0018")) {
                                            b = 6;
                                        }
                                        break;
                                    default:
                                        switch (iHashCode) {
                                            case 1477682:
                                                if (upperCase.equals("001C")) {
                                                    b = 22;
                                                }
                                                break;
                                            case 1477683:
                                                if (upperCase.equals("001D")) {
                                                    b = 23;
                                                }
                                                break;
                                        }
                                        break;
                                }
                                break;
                        }
                        break;
                }
            } else if (upperCase.equals("1100")) {
                b = 0;
            }
        } else if (upperCase.equals("0020")) {
            b = 24;
        }
        switch (b) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
                itemCommand.setContentDesc(i + "");
                break;
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
            case 15:
            case 16:
            case 17:
            case 18:
            case 19:
            case 20:
            case 21:
            case 22:
            case 23:
            case 24:
                itemCommand.setContentDesc(content + "");
                break;
            case 25:
            case 26:
                List<String> strList = StringUtil.getStrList(content, 4, content.length() / 4);
                String strSubstring = "";
                for (int i2 = 0; i2 < strList.size(); i2++) {
                    strSubstring = strSubstring + Integer.parseInt(strList.get(i2), 16) + Constants.ACCEPT_TIME_SEPARATOR_SP;
                }
                if (strSubstring != "") {
                    strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
                }
                itemCommand.setContentDesc(strSubstring);
                break;
            case 27:
                List<String> strList2 = StringUtil.getStrList(content, 4, content.length() / 4);
                String strSubstring2 = "";
                for (int i3 = 0; i3 < strList2.size(); i3++) {
                    strSubstring2 = strSubstring2 + (new BigDecimal(((int) ((short) Integer.parseInt(strList2.get(i3), 16))) + "").multiply(new BigDecimal("0.01")).floatValue() + "") + Constants.ACCEPT_TIME_SEPARATOR_SP;
                }
                if (strSubstring2 != "") {
                    strSubstring2 = strSubstring2.substring(0, strSubstring2.length() - 1);
                }
                itemCommand.setContentDesc(strSubstring2);
                break;
        }
    }

    private static void parseStatus(ItemCommand itemCommand) {
        int i;
        String content = itemCommand.getContent();
        String upperCase = itemCommand.getCommand().toUpperCase();
        boolean zEquals = false;
        try {
            i = Integer.parseInt(content, 16);
        } catch (Exception e) {
            e.printStackTrace();
            i = 0;
        }
        if (upperCase.equals("00AA")) {
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("0001")) {
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("000E") || upperCase.equals("000F") || upperCase.equals("0003")) {
            try {
                String[] realVal = toRealVal(content);
                i = Integer.parseInt(realVal[1], 2);
                zEquals = realVal[0].equals("1");
            } catch (Exception e2) {
                e2.printStackTrace();
            }
            if (zEquals) {
                i = -i;
            }
            itemCommand.setContentDesc(new BigDecimal(i + "").multiply(new BigDecimal("0.01")).floatValue() + "");
            return;
        }
        if (upperCase.equals("0009") || upperCase.equals("000A")) {
            if (i == 0) {
                i = 3;
            }
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("000B")) {
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("000D")) {
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("0011") || upperCase.equals("0037") || upperCase.equals("003A")) {
            byte[] bArrHexToByteArray = ByteHexUtil.hexToByteArray(content);
            StringBuilder sb = new StringBuilder();
            for (byte b : bArrHexToByteArray) {
                sb.append((char) b);
            }
            itemCommand.setContentDesc(sb.toString());
            return;
        }
        if (upperCase.equals("0012")) {
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("0013")) {
            itemCommand.setContentDesc((i + 1) + "");
            return;
        }
        if (upperCase.equals("FF00")) {
            itemCommand.setContentDesc(i + "");
        }
    }

    private static String[] toRealVal(String str) {
        String binaryString = Integer.toBinaryString(Integer.parseInt(str, 16));
        int length = (str.length() * 4) - binaryString.length();
        for (int i = 0; i < length; i++) {
            binaryString = MessageService.MSG_DB_READY_REPORT + binaryString;
        }
        return new String[]{binaryString.substring(0, 1), binaryString.substring(1)};
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static void parseSetting(ItemCommand itemCommand) {
        int i;
        String content = itemCommand.getContent();
        String upperCase = itemCommand.getCommand().toUpperCase();
        boolean zEquals = false;
        try {
            i = Integer.parseInt(content, 16);
        } catch (Exception e) {
            e.printStackTrace();
            i = 0;
        }
        String str = null;
        byte b = -1;
        switch (upperCase.hashCode()) {
            case 1477633:
                if (upperCase.equals("0001")) {
                    b = 0;
                }
                break;
            case 1477634:
                if (upperCase.equals("0002")) {
                    b = 1;
                }
                break;
            case 1477637:
                if (upperCase.equals("0005")) {
                    b = 2;
                }
                break;
            case 1477638:
                if (upperCase.equals("0006")) {
                    b = 3;
                }
                break;
            case 1477651:
                if (upperCase.equals("000C")) {
                    b = 4;
                }
                break;
            case 1477653:
                if (upperCase.equals("000E")) {
                    b = 5;
                }
                break;
            case 1477654:
                if (upperCase.equals("000F")) {
                    b = 6;
                }
                break;
            case 1477664:
                if (upperCase.equals("0011")) {
                    b = 10;
                }
                break;
            case 1477665:
                if (upperCase.equals("0012")) {
                    b = 11;
                }
                break;
            case 1477669:
                if (upperCase.equals("0016")) {
                    b = 12;
                }
                break;
            case 1477670:
                if (upperCase.equals("0017")) {
                    b = bz.k;
                }
                break;
            case 1477671:
                if (upperCase.equals("0018")) {
                    b = 7;
                }
                break;
            case 1477672:
                if (upperCase.equals("0019")) {
                    b = 8;
                }
                break;
            case 1477694:
                if (upperCase.equals("0020")) {
                    b = 9;
                }
                break;
            case 2154176:
                if (upperCase.equals("FF00")) {
                    b = bz.l;
                }
                break;
        }
        switch (b) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
                try {
                    String[] realVal = toRealVal(content);
                    i = Integer.parseInt(realVal[1], 2);
                    zEquals = realVal[0].equals("1");
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
                if (zEquals) {
                    i = -i;
                }
                str = new BigDecimal(i + "").multiply(new BigDecimal("0.01")).floatValue() + "";
                break;
            case 10:
            case 11:
                if (i == 0) {
                    i = 2;
                }
                str = i + "";
                break;
            case 12:
            case 13:
            case 14:
                str = i + "";
                break;
        }
        itemCommand.setContentDesc(str);
    }
}
