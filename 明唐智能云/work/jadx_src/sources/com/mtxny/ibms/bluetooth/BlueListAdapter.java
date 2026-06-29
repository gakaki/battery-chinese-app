package com.mtxny.ibms.bluetooth;

import android.bluetooth.BluetoothDevice;
import android.content.Context;
import android.graphics.Color;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.TextView;
import com.mtxny.ibms.R;
import com.mtxny.ibms.util.LogUtil;
import com.umeng.umcrash.BuildConfig;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public class BlueListAdapter extends BaseAdapter {
    public static int CONNECTED = 13;
    private static final String TAG = "BlueListAdapter";
    private ArrayList<BlueToothWapper> mBlueList;
    private Context mContext;
    private String[] mStateArray = {"未绑定", "绑定中", "已绑定", "已连接"};

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    public BlueListAdapter(Context context, ArrayList<BlueToothWapper> arrayList) {
        this.mBlueList = new ArrayList<>();
        this.mContext = context;
        ArrayList<BlueToothWapper> arrayList2 = new ArrayList<>();
        for (int i = 0; i < arrayList.size(); i++) {
            arrayList2.add(new BlueToothWapper(arrayList.get(i).name, arrayList.get(i).device));
        }
        this.mBlueList = arrayList2;
    }

    public BlueListAdapter(ArrayList<BlueToothWapper> arrayList, Context context) {
        this.mBlueList = new ArrayList<>();
        this.mContext = context;
        this.mBlueList = arrayList;
    }

    public void clearList() {
        ArrayList<BlueToothWapper> arrayList = this.mBlueList;
        if (arrayList != null) {
            arrayList.clear();
            notifyDataSetChanged();
        }
    }

    public ArrayList<BlueToothWapper> getmBlueList() {
        return this.mBlueList;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.mBlueList.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return this.mBlueList.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        View viewInflate;
        ViewHolder viewHolder;
        if (view == null) {
            viewHolder = new ViewHolder();
            viewInflate = LayoutInflater.from(this.mContext).inflate(R.layout.item_bluetooth, (ViewGroup) null);
            viewHolder.tv_blue_name = (TextView) viewInflate.findViewById(R.id.tv_blue_name);
            viewHolder.tv_blue_address = (TextView) viewInflate.findViewById(R.id.tv_blue_address);
            viewHolder.tv_blue_state = (TextView) viewInflate.findViewById(R.id.tv_blue_state);
            viewHolder.device_type_img = (ImageView) viewInflate.findViewById(R.id.device_type_img);
            viewInflate.setTag(viewHolder);
        } else {
            viewInflate = view;
            viewHolder = (ViewHolder) view.getTag();
        }
        viewHolder.tv_blue_name.setTextColor(Color.parseColor("#0384E6"));
        viewHolder.device_type_img.setImageResource(R.drawable.icon_blue_teeth02);
        BlueToothWapper blueToothWapper = this.mBlueList.get(i);
        String name = blueToothWapper.getDevice().getName();
        LogUtil.e(BuildConfig.BUILD_TYPE, "-----bt name-----" + name);
        if (name != null) {
            viewHolder.tv_blue_name.setText(name);
            if (name.matches("(B)\\d{3}[A-Z]{1}\\d{7}")) {
                viewHolder.device_type_img.setImageResource(R.drawable.icon_blue_bettery);
            }
        } else {
            LogUtil.e("bletest", "-----bt name null-----" + blueToothWapper.getDevice().getAddress());
        }
        viewHolder.tv_blue_address.setText(blueToothWapper.getDevice().getAddress());
        viewHolder.tv_blue_state.setVisibility(8);
        if (blueToothWapper.getBondStatus() != null) {
            viewHolder.tv_blue_name.setTextColor(Color.parseColor("#FF4A4A"));
            viewHolder.tv_blue_state.setVisibility(0);
            viewHolder.tv_blue_state.setText(blueToothWapper.getBondStatus());
        }
        return viewInflate;
    }

    public void add(BluetoothDevice bluetoothDevice) {
        for (int i = 0; i < this.mBlueList.size(); i++) {
            if (this.mBlueList.get(i).getDevice().getAddress().equals(bluetoothDevice.getAddress())) {
                return;
            }
        }
        String name = bluetoothDevice.getName();
        if (name != null) {
            this.mBlueList.add(new BlueToothWapper(name, bluetoothDevice));
            notifyDataSetChanged();
        }
    }

    public void updateConnectState(int i, String str) {
        updateConnectState(this.mBlueList.get(i).device, str);
    }

    public void updateSingleConnectState(BluetoothDevice bluetoothDevice, String str) {
        for (int i = 0; i < this.mBlueList.size(); i++) {
            if (this.mBlueList.get(i).getDevice().getAddress().equals(bluetoothDevice.getAddress())) {
                this.mBlueList.get(i).setBondStatus(str);
                notifyDataSetChanged();
                return;
            }
        }
    }

    public void updateConnectState(BluetoothDevice bluetoothDevice, String str) {
        for (int i = 0; i < this.mBlueList.size(); i++) {
            String address = this.mBlueList.get(i).getDevice().getAddress();
            if (address.equals(bluetoothDevice.getAddress())) {
                this.mBlueList.get(i).setBondStatus(str);
                notifyDataSetChanged();
            } else {
                Log.d(TAG, "updateConnectState: 新地址" + address + "---连接地址" + bluetoothDevice.getAddress());
                this.mBlueList.get(i).setBondStatus(null);
            }
        }
    }

    public final class ViewHolder {
        public ImageView device_type_img;
        public TextView tv_blue_address;
        public TextView tv_blue_name;
        public TextView tv_blue_state;

        public ViewHolder() {
        }
    }

    public static class BlueToothWapper {
        private String bondStatus;
        private BluetoothDevice device;
        public String name;

        public String getBondStatus() {
            return this.bondStatus;
        }

        public void setBondStatus(String str) {
            this.bondStatus = str;
        }

        public BluetoothDevice getDevice() {
            return this.device;
        }

        public void setDevice(BluetoothDevice bluetoothDevice) {
            this.device = bluetoothDevice;
        }

        public BlueToothWapper(String str, BluetoothDevice bluetoothDevice) {
            this.name = str;
            this.device = bluetoothDevice;
        }
    }
}
