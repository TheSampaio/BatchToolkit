# Batch Toolkit

A collection of high-efficiency Windows Batch scripts designed to automate system maintenance, hardware troubleshooting, and developer workflows.

## 📂 Project Structure

To maintain a clean environment, scripts are organized by their functional domain:

- `/hardware`: Drivers, peripherals, and HID device management.
- `/system`: OS optimizations, network refreshes, and cache management.
- `/dev-tools`: Automation for SQL Server, IIS, and local environment setups.

## 🚀 Featured Scripts

### Hardware
*   **[Reset-Microsoft-Peripherals.bat](./hardware/Reset-Microsoft-Peripherals.bat)**:
    - **Description**: Dynamically identifies and restarts Microsoft wireless HID devices (Mouse/Keyboard).
    - **How it works**: It scans for the Microsoft Vendor ID (`VID_045E`), trims the PnP Instance ID, and recycles the driver stack.
    - **Safety**: Automatically requests Administrator privileges and uses a localized system context to prevent "Drive not found" errors.

## 🛠️ Getting Started

1. **Clone the repository**:
    ```bash
    git clone https://github.com/TheSampaio/BatchToolkit.git
    ```

2. **Usage:** Simply run the desired `.bat` file. The scripts are built to self-elevate to Administrator mode where required.