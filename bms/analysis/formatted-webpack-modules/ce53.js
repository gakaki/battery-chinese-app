// Decompiled webpack i18n module ce53 from app-service.js
module.exports = function (e, t, n) {
  "use strict";
  var r = n("47a9");
  (Object.defineProperty(t, "__esModule", { value: !0 }), (t.default = void 0));
  var a,
    i,
    s = r(n("7ca3")),
    o =
      ((i = {
        bmsName: "\u8f7b\u98ceBMS",
        login: {
          account: "\u8d26\u53f7",
          password: "\u5bc6\u7801",
          confirmPassword: "\u786e\u8ba4\u5bc6\u7801",
          code: "\u9a8c\u8bc1\u7801",
          language: "\u8bed\u8a00",
          login: "\u767b\u5f55",
          register: "\u6ce8\u518c",
          serviceAgreement: "\u670d\u52a1\u534f\u8bae",
          privacyPolicy: "\u9690\u79c1\u6761\u6b3e",
          userManual: "\u7528\u6237\u624b\u518c",
          registerAccount: "\u6ce8\u518c\u8d26\u53f7",
          email: "\u90ae\u7bb1",
          emailCode: "\u90ae\u7bb1\u9a8c\u8bc1\u7801",
          getEmailCode: "\u83b7\u53d6\u90ae\u7bb1\u9a8c\u8bc1\u7801",
        },
        status: {
          connectSuccess: "\u8fde\u63a5\u6210\u529f",
          connected: "\u5df2\u8fde\u63a5",
          disconnected: "\u5df2\u65ad\u5f00",
          atRest: "\u9759\u6b62\u4e2d",
          charging: "\u5145\u7535\u4e2d",
          discharging: "\u653e\u7535\u4e2d",
          lastRemaining: "\u4e0a\u6b21\u5269\u4f59",
          hoursFull: "\u5c0f\u65f6\u5145\u6ee1",
          hoursEmpty: "\u5c0f\u65f6\u653e\u5b8c",
          notConnected: "\u5f53\u524d\u672a\u8fde\u63a5\u8bbe\u5907",
          bluetoothSearching: "\u6b63\u5728\u641c\u7d22\u84dd\u7259",
          deviceDisconnected: "\u5df2\u65ad\u5f00\u8bbe\u5907",
          disconnectedReconnecting:
            "\u84dd\u7259\u5df2\u65ad\u5f00,\u91cd\u8fde\u4e2d...",
        },
        common: {
          commonSettings: "\u5e38\u7528\u8bbe\u7f6e",
          autoConnectDeviceName:
            "\u81ea\u52a8\u8fde\u63a5\u8bbe\u5907\u540d\u79f0",
          bluetoothRunInBackground:
            "\u5141\u8bb8\u84dd\u7259\u5728\u540e\u53f0\u8fd0\u884c",
          localAppVersion: "\u672c\u5730App\u7248\u672c\u53f7",
          latestAppVersion: "\u6700\u65b0App\u7248\u672c\u53f7",
          currentUser: "\u5f53\u524d\u7528\u6237",
          changePassword: "\u4fee\u6539\u5bc6\u7801",
          logout: "\u9000\u51fa\u767b\u5f55",
          change: "\u4fee\u6539",
          exit: "\u9000\u51fa",
        },
        battery: {
          batterySettings: "\u7535\u6c60\u8bbe\u7f6e",
          designCapacity: "\u7535\u6c60\u8bbe\u8ba1\u5bb9\u91cf",
          actualCapacity: "\u7535\u6c60\u5b9e\u9645\u5bb9\u91cf",
          bluetoothCode: "\u7535\u6c60\u84dd\u7259\u7801",
          changeNumberOfSeries:
            "\u4fee\u6539\u7535\u6c60\u4e32\u6570(\u8c28\u614e\u4fee\u6539)",
        },
        cur: {
          current: "\u7535\u6d41",
          currentSettings: "\u7535\u6d41\u8bbe\u7f6e",
          chargeOvercurrentProtectValue:
            "\u5145\u7535\u8fc7\u6d41\u4fdd\u62a4\u503c",
          chargeOvercurrentProtectDelay:
            "\u5145\u7535\u8fc7\u6d41\u4fdd\u62a4\u5ef6\u65f6",
          dischargeOvercurrentProtectValue:
            "\u653e\u7535\u8fc7\u6d41\u4fdd\u62a4\u503c",
          dischargeOvercurrentProtectDelay:
            "\u653e\u7535\u8fc7\u6d41\u4fdd\u62a4\u5ef6\u65f6",
        },
        vol: {
          voltage: "\u7535\u538b",
          voltageDifference: "\u7535\u538b\u5dee",
          highestVoltage: "\u6700\u9ad8\u538b",
          minimumVoltage: "\u6700\u4f4e\u538b",
          voltageSettings: "\u7535\u538b\u8bbe\u7f6e",
          cellOvervoltageProtectValue:
            "\u5355\u4f53\u8fc7\u538b\u4fdd\u62a4\u503c",
          cellOvervoltageRecoveryValue:
            "\u5355\u4f53\u8fc7\u538b\u6062\u590d\u503c",
          cellOvervoltageProtectDelay:
            "\u5355\u4f53\u8fc7\u538b\u4fdd\u62a4\u5ef6\u65f6",
          cellUndervoltageProtectValue:
            "\u5355\u4f53\u6b20\u538b\u4fdd\u62a4\u503c",
          cellUndervoltageRecoveryValue:
            "\u5355\u4f53\u6b20\u538b\u6062\u590d\u503c",
          cellUndervoltageProtectDelay:
            "\u5355\u4f53\u6b20\u538b\u4fdd\u62a4\u5ef6\u65f6",
        },
        pow: { power: "\u529f\u7387" },
        tem: {
          cellTemperature: "\u7535\u82af\u6e29\u5ea6",
          temperatureInsideBox: "\u7bb1\u5185\u6e29\u5ea6",
          mosTemperature: "MOS\u6e29\u5ea6",
          temperatureSettings: "\u6e29\u5ea6\u8bbe\u7f6e",
          highTemperatureProtectValueOfPowerTube:
            "\u529f\u7387\u7ba1\u9ad8\u6e29\u4fdd\u62a4\u503c",
          highTemperatureRecoveryValueOfPowerTube:
            "\u529f\u7387\u7ba1\u9ad8\u6e29\u6062\u590d\u503c",
        },
        command: {
          sendBluetoothCommand: "\u53d1\u9001\u84dd\u7259\u6307\u4ee4",
          releaseAlarm: "\u89e3\u9664\u62a5\u8b66",
          restart: "\u91cd\u542f",
          restoreFactorySettings: "\u6062\u590d\u51fa\u5382\u8bbe\u7f6e",
          chargingMosSwitch: "\u5145\u7535MOS\u5f00\u5173",
          dischargingMosSwitch: "\u653e\u7535MOS\u5f00\u5173",
          chargingMatching: "\u5145\u7535\u5339\u914d",
          equalizationSwitch: "\u5747\u8861\u5f00\u5173",
          release: "\u7acb\u5373\u89e3\u9664",
          restartNow: "\u7acb\u5373\u91cd\u542f",
          restore: "\u786e\u8ba4\u6062\u590d",
          on: "\u5f00",
          off: "\u5173",
        },
        alarm: {
          noBatteryAlarm: "\u7535\u6c60\u65e0\u62a5\u8b66",
          chargeOvercurrent: "\u5145\u7535\u8fc7\u6d41",
          dischargeOvercurrent: "\u653e\u7535\u8fc7\u6d41",
          shortCircuitProtection: "\u77ed\u8def\u4fdd\u62a4",
          highChargeTemperature: "\u5145\u7535\u9ad8\u6e29",
          highDischargeTemperature: "\u653e\u7535\u9ad8\u6e29",
          lowChargeTemperature: "\u5145\u7535\u4f4e\u6e29",
          lowDischargeTemperature: "\u653e\u7535\u4f4e\u6e29",
          chargeMosBroken: "\u5145\u7535MOS\u574f",
          dischargeMosBroken: "\u653e\u7535MOS\u574f",
          cellOvervoltageProtection: "\u5355\u4f53\u8fc7\u538b\u4fdd\u62a4",
          cellUndervoltageProtection: "\u5355\u4f53\u6b20\u538b\u4fdd\u62a4",
        },
        error:
          ((a = {
            bluetoothCodeNot24digits: "\u84dd\u7259\u7801\u4e0d\u662f24\u4f4d",
            onlyForPaidUsers:
              "\u4ec5\u9650\u4ed8\u8d39\u7528\u6237\u4f7f\u7528",
            xx: "\u641c\u7d22\u8bbe\u5907\u5931\u8d25",
          }),
          (0, s.default)(a, "xx", "\u8bf7\u6253\u5f00\u84dd\u7259"),
          (0, s.default)(
            a,
            "xx",
            "\u672a\u83b7\u53d6\u5230\u8bbe\u5907\u4fe1\u606f",
          ),
          (0, s.default)(a, "xx", "xx"),
          (0, s.default)(a, "xx", "xx"),
          (0, s.default)(a, "xx", "xx"),
          (0, s.default)(a, "xx", "xx"),
          a),
        form: {
          cancel: "\u53d6\u6d88",
          confirm: "\u786e\u5b9a",
          inputAccount: "\u8bf7\u8f93\u5165\u8d26\u53f7",
          inputEmail: "\u8bf7\u8f93\u5165\u90ae\u7bb1",
          inputCorrectEmail:
            "\u8bf7\u8f93\u5165\u6b63\u786e\u7684\u90ae\u7bb1\u5730\u5740",
          inputEmailCode: "\u8bf7\u8f93\u5165\u90ae\u7bb1\u9a8c\u8bc1\u7801",
          inputPassword: "\u8bf7\u8f93\u5165\u5bc6\u7801",
          inputCode: "\u8bf7\u8f93\u5165\u8ba1\u7b97\u7ed3\u679c",
          inputNewPassword: "\u8bf7\u8f93\u5165\u65b0\u5bc6\u7801",
          inputPasswordAgain: "\u8bf7\u518d\u6b21\u8f93\u5165\u5bc6\u7801",
          passwordDoNotMatch:
            "\u4e24\u6b21\u5bc6\u7801\u8f93\u5165\u4e0d\u4e00\u81f4,\u8bf7\u91cd\u65b0\u8f93\u5165",
          passwordLengthError:
            "\u8bf7\u8f93\u51656\u523020\u4f4d\u7684\u5bc6\u7801",
          passwordChangeSuccess: "\u4fee\u6539\u5bc6\u7801\u6210\u529f",
          newPasswordIs: "\u65b0\u5bc6\u7801\uff1a",
          passwordChangeFailed: "\u4fee\u6539\u5bc6\u7801\u5931\u8d25",
          failedToObtainUserInformation:
            "\u83b7\u53d6\u7528\u6237\u4fe1\u606f\u5931\u8d25",
          clickRefresh: "\u70b9\u51fb\u5237\u65b0",
        },
        remainingCapacity: "\u5269\u4f59\u5bb9\u91cf",
        device: "\u8bbe\u5907",
        currentDevice: "\u5f53\u524d\u8bbe\u5907",
        updateTime: "\u66f4\u65b0\u65f6\u95f4",
        statusText: "\u72b6\u6001",
        numberOfSeries: "\u4e32\u6570",
        series: "\u4e32",
        totalDischarge: "\u603b\u653e\u7535",
        healthLevel: "\u5065\u5eb7\u5ea6",
        totalCharge: "\u603b\u5145\u7535",
        unlocking73VCharging: "\u89e3\u950173V\u5145\u7535",
        unlocking: "\u89e3\u9501",
        selectADevice: "\u8bf7\u9009\u62e9\u8bbe\u5907",
        close: "\u5173\u95ed",
        refresh: "\u5237\u65b0",
        commandSent: "\u6307\u4ee4\u5df2\u53d1\u9001",
        pleaseInter: "\u8bf7\u8f93\u5165",
        changePassword: "\u4fee\u6539\u5bc6\u7801",
        xx: "xx",
      }),
      (0, s.default)(i, "xx", "xx"),
      (0, s.default)(i, "xx", "xx"),
      i);
  t.default = o;
};
