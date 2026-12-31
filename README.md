# Batch Toolkit

A collection of high-efficiency Windows Batch scripts designed to automate system maintenance, hardware troubleshooting, and developer workflows.

## Showcase

![The Reset-Microsoft-Peripherals script open in a Windows console](docs/media/showcase-script.webp)

## 🚀 Key Features

- **Self-elevating scripts**: each script requests Administrator privileges automatically when it needs them.
- **Peripheral recovery**: restarts Microsoft wireless HID devices (mouse and keyboard) without unplugging them or rebooting.
- **Safe system context**: scripts run from a localized system context to prevent "Drive not found" errors.

## 📂 Project Structure

Scripts live in `src/`. As the toolkit grows, they are organized by functional domain:

- Hardware: drivers, peripherals and HID device management.
- System: OS optimizations, network refreshes and cache management.
- Dev tools: automation for SQL Server, IIS and local environment setups.

### Hardware scripts

*   **[Reset-Microsoft-Peripherals.bat](./src/Reset-Microsoft-Peripherals.bat)**:
    - **Description**: Dynamically identifies and restarts Microsoft wireless HID devices (Mouse/Keyboard).
    - **How it works**: It scans for the Microsoft Vendor ID (`VID_045E`), trims the PnP Instance ID, and recycles the driver stack.
    - **Safety**: Automatically requests Administrator privileges and uses a localized system context to prevent "Drive not found" errors.

## 🛠️ Getting Started

1. **Clone the repository**:
    ```bash
    git clone https://github.com/TheSampaio/BatchToolkit.git
    ```

2. **Usage:** Simply run the desired `.bat` file. The scripts are built to self-elevate to Administrator mode where required.